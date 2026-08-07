# -*- coding: utf-8 -*-
"""Update OSMFresh.PowerObjectsOSM from Overpass."""

from __future__ import annotations

import datetime as dt
import json
import time
from pathlib import Path
from typing import Any, Callable

from . import db
from . import overpass as op
from .geometry_util import (
    geometry_wkt_from_points,
    multipolygon_wkt_from_point,
    tags_value,
)
from .settings import DEFAULTS

LogFn = Callable[[str], None]


def _log(log: LogFn | None, message: str) -> None:
    if log:
        log(message)
    else:
        print(message)


def element_wkt(element: dict[str, Any]) -> str | None:
    if element["type"] == "node":
        return multipolygon_wkt_from_point(float(element["lon"]), float(element["lat"]))
    geometry = element.get("geometry") or []
    return geometry_wkt_from_points(geometry, allow_linestring=True)


def element_row(element: dict[str, Any]) -> dict[str, Any] | None:
    tags = element.get("tags") or {}
    wkt = element_wkt(element)
    if not wkt:
        return None
    return {
        "geom_wkt": wkt,
        "osm_type": element["type"],
        "osm_id": int(element["id"]),
        "name": tags_value(tags, "name", "name:ru"),
        "name_ru": tags_value(tags, "name:ru", "name"),
        "power": tags_value(tags, "power"),
        "substation": tags_value(tags, "substation"),
        "operator": tags_value(tags, "operator"),
        "voltage": tags_value(tags, "voltage"),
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
                    geom geometry(MultiPolygon, 4326),
                    osm_type varchar,
                    osm_id bigint,
                    name text,
                    name_ru text,
                    power text,
                    substation text,
                    operator text,
                    voltage text,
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
            (geom, osm_type, osm_id, name, name_ru, power, substation, operator, voltage, tags)
        VALUES
            (ST_GeomFromEWKT(%s), %s, %s, %s, %s, %s, %s, %s, %s, %s::jsonb)
        """
    ).format(schema=db.sql.Identifier(schema), table=db.sql.Identifier(table))
    values = [
        (
            f"SRID=4326;{row['geom_wkt']}",
            row["osm_type"],
            row["osm_id"],
            row["name"],
            row["name_ru"],
            row["power"],
            row["substation"],
            row["operator"],
            row["voltage"],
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
            db.sql.SQL("CREATE INDEX {idx} ON {schema}.{table} (power)").format(
                idx=db.sql.Identifier(f"{table}_power_idx"),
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
    area_name: str,
    downloaded: int,
    inserted: int,
    elapsed_s: float,
    overpass_url: str,
    report_path: Path,
) -> Path:
    report_path.parent.mkdir(parents=True, exist_ok=True)
    generated_at = dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    lines = [
        "# Обновление OSM-энергообъектов",
        "",
        f"Дата формирования: {generated_at}",
        "",
        f"- Источник: `{overpass_url}`.",
        f"- Область: `{area_name}`.",
        f"- Целевая таблица: `{schema}.{table}`.",
        f"- Геометрия: `MultiPolygon`, SRID 4326.",
        f"- Получено элементов Overpass: {downloaded}.",
        f"- Загружено строк в PostGIS: {inserted}.",
        f"- Время выполнения: {elapsed_s:.1f} сек.",
        "",
        "Рабочие таблицы электросетей и адресов не изменялись.",
        "",
    ]
    report_path.write_text("\n".join(lines), encoding="utf-8")
    return report_path


def run(
    *,
    connection: dict[str, Any],
    schema: str | None = None,
    table: str | None = None,
    area_name: str | None = None,
    overpass_url: str | None = None,
    overpass_timeout_s: int | None = None,
    use_mirrors: bool = True,
    report_path: Path | None = None,
    log: LogFn | None = None,
    should_cancel: Callable[[], bool] | None = None,
    checkpoint=None,
    step_id: str = "power",
) -> dict[str, Any]:
    schema = schema or DEFAULTS["schema"]
    table = table or DEFAULTS["power_table"]
    area_name = area_name or DEFAULTS["area_name"]
    overpass_url = overpass_url or DEFAULTS["overpass_url"]
    overpass_timeout_s = int(overpass_timeout_s or DEFAULTS["overpass_timeout_s"])

    started = time.monotonic()
    if should_cancel and should_cancel():
        raise RuntimeError("Отменено пользователем.")

    _log(log, f"Downloading OSM power objects → {schema}.{table}: area `{area_name}` (запросы по очереди)")
    named_queries = op.power_queries_area(area_name, timeout_s=overpass_timeout_s)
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
        report_path = Path("docs") / "OSMFresh" / "osm_power_objects_update.md"
    output = write_report(
        schema=schema,
        table=table,
        area_name=area_name,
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
        "area_name": area_name,
        "downloaded": len(elements),
        "inserted": len(rows),
        "elapsed_s": elapsed_s,
        "report": str(output),
    }
