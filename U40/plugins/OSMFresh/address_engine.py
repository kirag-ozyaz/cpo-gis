# -*- coding: utf-8 -*-
"""Update OSMFresh address tables from Overpass."""

from __future__ import annotations

import datetime as dt
import time
from pathlib import Path
from typing import Any, Callable

from . import db
from . import overpass as op
from .geometry_util import (
    house_as_int,
    multipolygon_wkt_from_point,
    multipolygon_wkt_from_ring,
    tags_value,
)
from .settings import DEFAULTS

LogFn = Callable[[str], None]


def _log(log: LogFn | None, message: str) -> None:
    if log:
        log(message)
    else:
        print(message)


def cable_bbox(conn, network_schema: str, cable_tables: list[str], buffer_deg: float) -> tuple[float, float, float, float]:
    union_sql = db.sql.SQL(" UNION ALL ").join(
        db.sql.SQL("SELECT geom FROM {schema}.{table} WHERE geom IS NOT NULL").format(
            schema=db.sql.Identifier(network_schema),
            table=db.sql.Identifier(table),
        )
        for table in cable_tables
    )
    query = db.sql.SQL(
        """
        WITH all_geom AS ({union_sql})
        SELECT json_build_array(
            ST_YMin(extent),
            ST_XMin(extent),
            ST_YMax(extent),
            ST_XMax(extent)
        )
        FROM (SELECT ST_Extent(geom) AS extent FROM all_geom) AS bounds
        """
    ).format(union_sql=union_sql)
    row = db.fetch_one(conn, query)
    if not row or row[0] is None:
        raise RuntimeError("Не удалось вычислить bbox по кабельным линиям.")
    values = row[0]
    if isinstance(values, str):
        import json

        values = json.loads(values)
    south, west, north, east = [float(v) for v in values]
    return (
        south - buffer_deg,
        west - buffer_deg,
        north + buffer_deg,
        east + buffer_deg,
    )


def element_wkt(element: dict[str, Any]) -> str | None:
    if element["type"] == "node":
        return multipolygon_wkt_from_point(float(element["lon"]), float(element["lat"]))
    geometry = element.get("geometry") or []
    if len(geometry) < 4:
        return None
    coords = [(float(p["lon"]), float(p["lat"])) for p in geometry]
    return multipolygon_wkt_from_ring(coords)


def element_row(element: dict[str, Any]) -> dict[str, Any] | None:
    tags = element.get("tags") or {}
    wkt = element_wkt(element)
    if not wkt:
        return None
    street = tags_value(tags, "addr:street", "addr:road")
    house_number = tags_value(tags, "addr:housenumber")
    city = tags_value(tags, "addr:city")
    place = tags_value(tags, "addr:place")
    name = tags_value(tags, "name", "name:ru")
    if not any([street, house_number, place, name]):
        return None
    return {
        "geom_wkt": wkt,
        "fid": None,
        "BUILDING": tags_value(tags, "building"),
        "ADDR_CITY": city,
        "A_STRT": street,
        "A_SBRB": tags_value(tags, "addr:suburb"),
        "A_HSNMBR": house_number,
        "ADDR_PLACE": place,
        "B_LEVELS": tags_value(tags, "building:levels"),
        "NAME": name,
        "NAME_EN": tags_value(tags, "name:en"),
        "NAME_RU": tags_value(tags, "name:ru", "name"),
        "OSM_TYPE": element["type"],
        "OSM_ID": int(element["id"]),
        "Comments": None,
        "Picture": None,
        "isAbonent": None,
        "isMapID": None,
        "RaionName": None,
        "Sity": city,
        "streetName": street,
        "streetNameSocr": None,
        "NameSocr": None,
        "HousePrefixReplace1": None,
        "House": house_as_int(house_number),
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
                    fid bigint,
                    "BUILDING" varchar,
                    "ADDR_CITY" varchar,
                    "A_STRT" varchar,
                    "A_SBRB" varchar,
                    "A_HSNMBR" varchar,
                    "ADDR_PLACE" varchar,
                    "B_LEVELS" varchar,
                    "NAME" varchar,
                    "NAME_EN" varchar,
                    "NAME_RU" varchar,
                    "OSM_TYPE" varchar,
                    "OSM_ID" bigint,
                    "Comments" varchar,
                    "Picture" varchar,
                    "isAbonent" boolean,
                    "isMapID" boolean,
                    "RaionName" text,
                    "Sity" text,
                    "streetName" text,
                    "streetNameSocr" text,
                    "NameSocr" text,
                    "HousePrefixReplace1" text,
                    "House" integer
                )
                """
            ).format(schema=db.sql.Identifier(schema), table=db.sql.Identifier(table))
        )


def insert_rows(conn, schema: str, table: str, rows: list[dict[str, Any]]) -> None:
    if not rows:
        return
    columns = [
        "geom_wkt",
        "fid",
        "BUILDING",
        "ADDR_CITY",
        "A_STRT",
        "A_SBRB",
        "A_HSNMBR",
        "ADDR_PLACE",
        "B_LEVELS",
        "NAME",
        "NAME_EN",
        "NAME_RU",
        "OSM_TYPE",
        "OSM_ID",
        "Comments",
        "Picture",
        "isAbonent",
        "isMapID",
        "RaionName",
        "Sity",
        "streetName",
        "streetNameSocr",
        "NameSocr",
        "HousePrefixReplace1",
        "House",
    ]
    insert_columns = [
        "geom",
        "fid",
        "BUILDING",
        "ADDR_CITY",
        "A_STRT",
        "A_SBRB",
        "A_HSNMBR",
        "ADDR_PLACE",
        "B_LEVELS",
        "NAME",
        "NAME_EN",
        "NAME_RU",
        "OSM_TYPE",
        "OSM_ID",
        "Comments",
        "Picture",
        "isAbonent",
        "isMapID",
        "RaionName",
        "Sity",
        "streetName",
        "streetNameSocr",
        "NameSocr",
        "HousePrefixReplace1",
        "House",
    ]
    values_sql = db.sql.SQL(", ").join(
        [db.sql.SQL("ST_GeomFromEWKT(%s)")] + [db.sql.Placeholder() for _ in columns[1:]]
    )
    query = db.sql.SQL(
        """
        INSERT INTO {schema}.{table} ({insert_columns})
        VALUES ({values_sql})
        """
    ).format(
        schema=db.sql.Identifier(schema),
        table=db.sql.Identifier(table),
        insert_columns=db.sql.SQL(", ").join(db.sql.Identifier(col) for col in insert_columns),
        values_sql=values_sql,
    )
    prepared = []
    for row in rows:
        values = [row[col] for col in columns]
        values[0] = f"SRID=4326;{values[0]}"
        prepared.append(values)
    db.executemany(conn, query, prepared)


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
            db.sql.SQL("CREATE INDEX {idx} ON {schema}.{table} ({osm_id})").format(
                idx=db.sql.Identifier(f"{table}_osm_id_idx"),
                schema=db.sql.Identifier(schema),
                table=db.sql.Identifier(table),
                osm_id=db.sql.Identifier("OSM_ID"),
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
    bbox: tuple[float, float, float, float] | None,
    downloaded: int,
    inserted: int,
    elapsed_s: float,
    overpass_url: str,
    include_buildings: bool,
    report_path: Path,
) -> Path:
    report_path.parent.mkdir(parents=True, exist_ok=True)
    generated_at = dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    lines = [
        "# Обновление свежих OSM-адресов",
        "",
        f"Дата формирования: {generated_at}",
        "",
        f"- Источник: `{overpass_url}`.",
        f"- Целевая таблица: `{schema}.{table}`.",
        f"- Режим запроса: {query_description}.",
        (
            f"- BBOX: south={bbox[0]}, west={bbox[1]}, north={bbox[2]}, east={bbox[3]}."
            if bbox
            else "- BBOX: не использовался."
        ),
        f"- Включать здания без адресов: {'да' if include_buildings else 'нет'}.",
        f"- Геометрия: `MultiPolygon`, SRID 4326.",
        f"- Получено элементов Overpass: {downloaded}.",
        f"- Загружено строк в PostGIS: {inserted}.",
        f"- Время выполнения: {elapsed_s:.1f} сек.",
        "",
        "Старая таблица `Sity.MapObjectOSM` не изменялась.",
        "",
    ]
    report_path.write_text("\n".join(lines), encoding="utf-8")
    return report_path


def run(
    *,
    connection: dict[str, Any],
    schema: str | None = None,
    table: str | None = None,
    query_mode: str = "bbox",
    area_name: str | None = None,
    overpass_url: str | None = None,
    overpass_timeout_s: int | None = None,
    use_mirrors: bool = True,
    include_buildings: bool | None = None,
    bbox_buffer_deg: float | None = None,
    network_schema: str | None = None,
    cable_tables: list[str] | None = None,
    report_path: Path | None = None,
    log: LogFn | None = None,
    should_cancel: Callable[[], bool] | None = None,
    checkpoint=None,
    step_id: str = "addresses",
) -> dict[str, Any]:
    schema = schema or DEFAULTS["schema"]
    table = table or DEFAULTS["bbox_table"]
    area_name = area_name or DEFAULTS["area_name"]
    overpass_url = overpass_url or DEFAULTS["overpass_url"]
    overpass_timeout_s = int(overpass_timeout_s or DEFAULTS["overpass_timeout_s"])
    include_buildings = DEFAULTS["include_buildings"] if include_buildings is None else include_buildings
    bbox_buffer_deg = float(bbox_buffer_deg if bbox_buffer_deg is not None else DEFAULTS["bbox_buffer_deg"])
    network_schema = network_schema or DEFAULTS["network_schema"]
    cable_tables = list(cable_tables or DEFAULTS["cable_tables"])
    query_mode = query_mode.lower()

    started = time.monotonic()
    bbox = None
    if query_mode == "area":
        query_description = f"административная область `{area_name}` (запросы по очереди)"
        named_queries = op.address_queries_area(
            area_name, timeout_s=overpass_timeout_s, include_buildings=include_buildings
        )
    elif query_mode == "bbox":
        with db.connect(connection) as conn:
            db.execute(conn, "SET statement_timeout = '10min'")
            bbox = cable_bbox(conn, network_schema, cable_tables, bbox_buffer_deg)
        query_description = "bbox по кабельным линиям (запросы по очереди)"
        named_queries = op.address_queries_bbox(
            bbox, timeout_s=overpass_timeout_s, include_buildings=include_buildings
        )
    else:
        raise ValueError("query_mode должен быть `bbox` или `area`.")

    if should_cancel and should_cancel():
        raise RuntimeError("Отменено пользователем.")

    _log(log, f"Downloading Overpass addresses → {schema}.{table}: {query_description}")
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
        report_path = Path("docs") / "OSMFresh" / f"osm_fresh_update_{query_mode}.md"
    output = write_report(
        schema=schema,
        table=table,
        query_description=query_description,
        bbox=bbox,
        downloaded=len(elements),
        inserted=len(rows),
        elapsed_s=elapsed_s,
        overpass_url=overpass_url,
        include_buildings=include_buildings,
        report_path=report_path,
    )
    _log(log, f"Created {schema}.{table}: downloaded={len(elements)}, inserted={len(rows)}")
    return {
        "schema": schema,
        "table": table,
        "query_mode": query_mode,
        "query_description": query_description,
        "downloaded": len(elements),
        "inserted": len(rows),
        "elapsed_s": elapsed_s,
        "report": str(output),
    }
