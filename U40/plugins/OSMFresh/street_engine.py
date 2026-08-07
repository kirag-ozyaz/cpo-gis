# -*- coding: utf-8 -*-
"""Update OSMFresh.StreetsOSM from Overpass (named highways)."""

from __future__ import annotations

import datetime as dt
import json
import time
from pathlib import Path
from typing import Any, Callable

from . import address_engine
from . import db
from . import overpass as op
from .geometry_util import multilinestring_wkt, tags_value
from .settings import DEFAULTS

LogFn = Callable[[str], None]


def _log(log: LogFn | None, message: str) -> None:
    if log:
        log(message)
    else:
        print(message)


def element_wkt(element: dict[str, Any]) -> str | None:
    if element.get("type") != "way":
        return None
    geometry = element.get("geometry") or []
    if len(geometry) < 2:
        return None
    coords = [(float(p["lon"]), float(p["lat"])) for p in geometry]
    return multilinestring_wkt(coords)


def element_row(element: dict[str, Any]) -> dict[str, Any] | None:
    tags = element.get("tags") or {}
    name = tags_value(tags, "name", "name:ru", "name:en", "ref")
    if not name:
        return None
    wkt = element_wkt(element)
    if not wkt:
        return None
    return {
        "geom_wkt": wkt,
        "osm_type": element["type"],
        "osm_id": int(element["id"]),
        "name": name,
        "name_ru": tags_value(tags, "name:ru", "name"),
        "highway": tags_value(tags, "highway"),
        "ref": tags_value(tags, "ref"),
        "streetName": tags_value(tags, "name", "name:ru", "ref"),
        "tags": json.dumps(tags, ensure_ascii=False),
    }


def create_target_table(conn, schema: str, table: str) -> None:
    with conn.cursor() as cur:
        cur.execute(
            db.sql.SQL("CREATE SCHEMA IF NOT EXISTS {schema}").format(schema=db.sql.Identifier(schema))
        )
        cur.execute(
            db.sql.SQL("DROP TABLE IF EXISTS {schema}.{table}").format(
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
            )
        )
        cur.execute(
            db.sql.SQL(
                """
                CREATE TABLE {schema}.{table} (
                    id serial PRIMARY KEY,
                    geom geometry(MultiLineString, 4326),
                    osm_type varchar,
                    osm_id bigint,
                    name text,
                    name_ru text,
                    highway text,
                    ref text,
                    "streetName" text,
                    tags jsonb
                )
                """
            ).format(schema=db.sql.Identifier(schema), table=db.sql.Identifier(table))
        )


def insert_rows(conn, schema: str, table: str, rows: list[dict[str, Any]]) -> None:
    if not rows:
        return
    query = db.sql.SQL(
        """
        INSERT INTO {schema}.{table}
            (geom, osm_type, osm_id, name, name_ru, highway, ref, "streetName", tags)
        VALUES
            (ST_GeomFromEWKT(%s), %s, %s, %s, %s, %s, %s, %s, %s::jsonb)
        """
    ).format(schema=db.sql.Identifier(schema), table=db.sql.Identifier(table))
    values = [
        (
            f"SRID=4326;{row['geom_wkt']}",
            row["osm_type"],
            row["osm_id"],
            row["name"],
            row["name_ru"],
            row["highway"],
            row["ref"],
            row["streetName"],
            row["tags"],
        )
        for row in rows
    ]
    db.executemany(conn, query, values)


def add_indexes(conn, schema: str, table: str) -> None:
    with conn.cursor() as cur:
        cur.execute(
            db.sql.SQL("CREATE INDEX {idx} ON {schema}.{table} USING gist (geom)").format(
                idx=db.sql.Identifier(f"{table}_geom_gix"),
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
            )
        )
        cur.execute(
            db.sql.SQL("CREATE INDEX {idx} ON {schema}.{table} (osm_id)").format(
                idx=db.sql.Identifier(f"{table}_osm_id_idx"),
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
            )
        )
        cur.execute(
            db.sql.SQL('CREATE INDEX {idx} ON {schema}.{table} ("streetName")').format(
                idx=db.sql.Identifier(f"{table}_street_name_idx"),
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
            )
        )
        cur.execute(
            db.sql.SQL("CREATE INDEX {idx} ON {schema}.{table} (highway)").format(
                idx=db.sql.Identifier(f"{table}_highway_idx"),
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
            )
        )
        cur.execute(
            db.sql.SQL("ANALYZE {schema}.{table}").format(
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
            )
        )


def write_report(
    *,
    schema: str,
    table: str,
    query_description: str,
    downloaded: int,
    inserted: int,
    elapsed_s: float,
    overpass_url: str,
    report_path: Path,
) -> Path:
    report_path.parent.mkdir(parents=True, exist_ok=True)
    generated_at = dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    lines = [
        "# Обновление OSM-улиц",
        "",
        f"Дата формирования: {generated_at}",
        "",
        f"- Источник: `{overpass_url}`.",
        f"- Режим: {query_description}.",
        f"- Целевая таблица: `{schema}.{table}`.",
        f"- Геометрия: `MultiLineString`, SRID 4326.",
        f"- Получено элементов Overpass: {downloaded}.",
        f"- Загружено строк в PostGIS: {inserted}.",
        f"- Время выполнения: {elapsed_s:.1f} сек.",
        "",
    ]
    report_path.write_text("\n".join(lines), encoding="utf-8")
    return report_path


def run(
    *,
    connection: dict[str, Any],
    schema: str | None = None,
    table: str | None = None,
    query_mode: str = "area",
    area_name: str | None = None,
    overpass_url: str | None = None,
    overpass_timeout_s: int | None = None,
    use_mirrors: bool = True,
    bbox_buffer_deg: float | None = None,
    network_schema: str | None = None,
    cable_tables: list[str] | None = None,
    report_path: Path | None = None,
    log: LogFn | None = None,
    should_cancel: Callable[[], bool] | None = None,
    checkpoint=None,
    step_id: str = "streets",
) -> dict[str, Any]:
    schema = schema or DEFAULTS["schema"]
    table = table or DEFAULTS["streets_table"]
    area_name = area_name or DEFAULTS["area_name"]
    overpass_url = overpass_url or DEFAULTS["overpass_url"]
    overpass_timeout_s = int(overpass_timeout_s or DEFAULTS["overpass_timeout_s"])
    bbox_buffer_deg = float(bbox_buffer_deg if bbox_buffer_deg is not None else DEFAULTS["bbox_buffer_deg"])
    network_schema = network_schema or DEFAULTS["network_schema"]
    cable_tables = list(cable_tables or DEFAULTS["cable_tables"])
    query_mode = query_mode.lower()

    started = time.monotonic()
    if should_cancel and should_cancel():
        raise RuntimeError("Отменено пользователем.")

    if query_mode == "bbox":
        with db.connect(connection) as conn:
            db.execute(conn, "SET statement_timeout = '10min'")
            bbox = address_engine.cable_bbox(conn, network_schema, cable_tables, bbox_buffer_deg)
        query_description = "улицы по bbox КЛ (запросы по очереди)"
        named_queries = op.street_queries_bbox(bbox, timeout_s=overpass_timeout_s)
    elif query_mode == "area":
        query_description = f"улицы по области `{area_name}` (запросы по очереди)"
        named_queries = op.street_queries_area(area_name, timeout_s=overpass_timeout_s)
    else:
        raise ValueError("query_mode должен быть `bbox` или `area`.")

    _log(log, f"Downloading OSM streets → {schema}.{table}: {query_description}")
    from .checkpoint import download_with_checkpoint

    elements = download_with_checkpoint(
        checkpoint,
        step_id,
        named_queries,
        url=overpass_url,
        timeout_s=overpass_timeout_s,
        use_mirrors=use_mirrors,
        log=log,
        should_cancel=should_cancel,
    )
    rows = [row for element in elements if (row := element_row(element))]

    if should_cancel and should_cancel():
        raise RuntimeError("Отменено пользователем.")

    with db.connect(connection) as conn:
        db.execute(conn, "SET statement_timeout = '10min'")
        create_target_table(conn, schema, table)
        insert_rows(conn, schema, table, rows)
        add_indexes(conn, schema, table)
        conn.commit()

    elapsed_s = time.monotonic() - started
    if report_path is None:
        report_path = Path("docs") / "OSMFresh" / "osm_streets_update.md"
    output = write_report(
        schema=schema,
        table=table,
        query_description=query_description,
        downloaded=len(elements),
        inserted=len(rows),
        elapsed_s=elapsed_s,
        overpass_url=overpass_url,
        report_path=report_path,
    )
    _log(log, f"Created {schema}.{table}: downloaded={len(elements)}, inserted={len(rows)}")
    return {
        "schema": schema,
        "table": table,
        "query_mode": query_mode,
        "downloaded": len(elements),
        "inserted": len(rows),
        "elapsed_s": elapsed_s,
        "report": str(output),
    }
