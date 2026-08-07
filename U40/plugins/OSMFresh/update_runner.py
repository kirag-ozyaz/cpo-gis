# -*- coding: utf-8 -*-
"""Orchestrate full OSMFresh update (bbox + area + power + streets)."""

from __future__ import annotations

import datetime as dt
import time
from pathlib import Path
from typing import Any, Callable

from . import address_engine
from . import power_engine
from . import street_engine
from .checkpoint import CheckpointStore, fingerprint
from .settings import DEFAULTS

LogFn = Callable[[str], None]


def _log(log: LogFn | None, message: str) -> None:
    if log:
        log(message)
    else:
        print(message)


def write_summary(results: list[dict[str, Any]], elapsed_s: float, *, schema: str, area_name: str, report_path: Path) -> Path:
    report_path.parent.mkdir(parents=True, exist_ok=True)
    generated_at = dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    lines = [
        "# Полное обновление OSM из Overpass",
        "",
        f"Дата формирования: {generated_at}",
        "",
        f"- Схема: `{schema}`.",
        f"- Область: `{area_name}`.",
        f"- Геометрия адресов/power: `MultiPolygon`; улицы: `MultiLineString`, SRID 4326.",
        f"- Общее время: {elapsed_s:.1f} сек.",
        "",
        "## Таблицы",
        "",
    ]
    for item in results:
        skip = " (из чекпоинта)" if item.get("from_checkpoint") else ""
        lines.append(
            f"- `{item['schema']}.{item['table']}`: "
            f"элементов Overpass={item['downloaded']}, "
            f"вставлено={item['inserted']}, "
            f"время={item['elapsed_s']:.1f} сек.{skip}"
        )
    lines.extend(
        [
            "",
            "Старые таблицы `Sity.*` и `NetworkElectric.*` не изменялись.",
            "",
        ]
    )
    report_path.write_text("\n".join(lines), encoding="utf-8")
    return report_path


def run_all(
    *,
    connection: dict[str, Any],
    schema: str | None = None,
    area_name: str | None = None,
    bbox_table: str | None = None,
    area_table: str | None = None,
    power_table: str | None = None,
    streets_table: str | None = None,
    update_bbox: bool = True,
    update_area: bool = True,
    update_power: bool = True,
    update_streets: bool = True,
    overpass_url: str | None = None,
    overpass_timeout_s: int | None = None,
    use_mirrors: bool = True,
    include_buildings: bool | None = None,
    bbox_buffer_deg: float | None = None,
    reports_dir: Path | None = None,
    resume: bool = True,
    resume_ttl_hours: float = 24.0,
    clear_checkpoint: bool = False,
    log: LogFn | None = None,
    should_cancel: Callable[[], bool] | None = None,
) -> dict[str, Any]:
    schema = schema or DEFAULTS["schema"]
    area_name = area_name or DEFAULTS["area_name"]
    bbox_table = bbox_table or DEFAULTS["bbox_table"]
    area_table = area_table or DEFAULTS["area_table"]
    power_table = power_table or DEFAULTS["power_table"]
    streets_table = streets_table or DEFAULTS["streets_table"]
    reports_dir = Path(reports_dir or Path("docs") / "OSMFresh")

    planned: list[str] = []
    if update_bbox:
        planned.append("bbox")
    if update_area:
        planned.append("area")
    if update_power:
        planned.append("power")
    if update_streets:
        planned.append("streets")

    if not planned:
        raise RuntimeError("Нечего обновлять: все шаги отключены.")

    store = CheckpointStore(reports_dir, ttl_hours=resume_ttl_hours, log=log)
    if clear_checkpoint:
        store.clear()

    fp = fingerprint(
        {
            "schema": schema,
            "area_name": area_name,
            "bbox_table": bbox_table,
            "area_table": area_table,
            "power_table": power_table,
            "streets_table": streets_table,
            "update_bbox": update_bbox,
            "update_area": update_area,
            "update_power": update_power,
            "update_streets": update_streets,
            "include_buildings": include_buildings,
            "overpass_url": overpass_url,
        }
    )
    store.begin_or_resume(fp=fp, planned=planned, resume=resume)

    started = time.monotonic()
    results: list[dict[str, Any]] = []

    common = dict(
        connection=connection,
        schema=schema,
        overpass_url=overpass_url,
        overpass_timeout_s=overpass_timeout_s,
        use_mirrors=use_mirrors,
        log=log,
        should_cancel=should_cancel,
        checkpoint=store,
    )

    def _run_step(step_id: str, runner) -> None:
        if store.is_step_done(step_id):
            cached = store.get_step_result(step_id) or {}
            _log(log, f"Skip {step_id}: уже в чекпоинте ({cached.get('table')})")
            results.append(
                {
                    "schema": cached.get("schema", schema),
                    "table": cached.get("table", step_id),
                    "downloaded": cached.get("downloaded", 0),
                    "inserted": cached.get("inserted", 0),
                    "elapsed_s": float(cached.get("elapsed_s") or 0),
                    "report": cached.get("report"),
                    "from_checkpoint": True,
                }
            )
            return
        result = runner()
        store.mark_step_done(step_id, result)
        results.append(result)

    if update_bbox:
        _run_step(
            "bbox",
            lambda: address_engine.run(
                **common,
                table=bbox_table,
                query_mode="bbox",
                include_buildings=include_buildings,
                bbox_buffer_deg=bbox_buffer_deg,
                report_path=reports_dir / "osm_fresh_update_bbox.md",
                step_id="bbox",
            ),
        )
    else:
        _log(log, f"Skip {schema}.{bbox_table}")

    if update_area:
        _run_step(
            "area",
            lambda: address_engine.run(
                **common,
                table=area_table,
                query_mode="area",
                area_name=area_name,
                include_buildings=include_buildings,
                report_path=reports_dir / "osm_fresh_update.md",
                step_id="area",
            ),
        )
    else:
        _log(log, f"Skip {schema}.{area_table}")

    if update_power:
        _run_step(
            "power",
            lambda: power_engine.run(
                **common,
                table=power_table,
                area_name=area_name,
                report_path=reports_dir / "osm_power_objects_update.md",
                step_id="power",
            ),
        )
    else:
        _log(log, f"Skip {schema}.{power_table}")

    if update_streets:
        _run_step(
            "streets",
            lambda: street_engine.run(
                **common,
                table=streets_table,
                query_mode="area",
                area_name=area_name,
                bbox_buffer_deg=bbox_buffer_deg,
                report_path=reports_dir / "osm_streets_update.md",
                step_id="streets",
            ),
        )
    else:
        _log(log, f"Skip {schema}.{streets_table}")

    elapsed_s = time.monotonic() - started
    summary = write_summary(
        results,
        elapsed_s,
        schema=schema,
        area_name=area_name,
        report_path=reports_dir / "osm_all_update.md",
    )
    store.finish_success()
    _log(log, f"OSM update finished in {elapsed_s:.1f}s → {summary}")
    return {
        "results": results,
        "elapsed_s": elapsed_s,
        "summary": str(summary),
    }
