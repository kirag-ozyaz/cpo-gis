# -*- coding: utf-8 -*-
"""CLI entry for OSMFresh update (same logic as QGIS UI).

Usage (from repo root or with PYTHONPATH=U40/plugins):

  python -m OSMFresh.cli
  python U40/plugins/OSMFresh/cli.py

Env: PGHOST, PGPORT, PGDATABASE, PGUSER, PGPASSWORD,
     OSM_SKIP_BBOX=1, OSM_SKIP_AREA=1, OSM_SKIP_POWER=1, OSM_SKIP_STREETS=1,
     OSM_RESUME=0, OSM_RESUME_TTL_HOURS=24, OSM_CLEAR_CHECKPOINT=1,
     OSM_AREA_NAME, OVERPASS_URL, OSM_FRESH_SCHEMA, …
"""

from __future__ import annotations

import os
import sys
from pathlib import Path


def _ensure_package_path() -> None:
    here = Path(__file__).resolve().parent
    plugins = here.parent
    if str(plugins) not in sys.path:
        sys.path.insert(0, str(plugins))


def main() -> None:
    _ensure_package_path()
    # Allow running as script: python …/OSMFresh/cli.py
    if __package__ in (None, ""):
        import OSMFresh.update_runner as update_runner
        from OSMFresh.settings import DEFAULTS, Settings
    else:
        from . import update_runner
        from .settings import DEFAULTS, Settings

    settings = Settings()
    # CLI flags via env override QgsSettings checkboxes
    update_bbox = os.environ.get("OSM_SKIP_BBOX", "0") != "1"
    update_area = os.environ.get("OSM_SKIP_AREA", "0") != "1"
    update_power = os.environ.get("OSM_SKIP_POWER", "0") != "1"
    update_streets = os.environ.get("OSM_SKIP_STREETS", "0") != "1"
    resume = os.environ.get("OSM_RESUME", "1" if settings.resume_enabled else "0") == "1"
    clear_checkpoint = os.environ.get("OSM_CLEAR_CHECKPOINT", "0") == "1"
    ttl = float(os.environ.get("OSM_RESUME_TTL_HOURS", str(settings.resume_ttl_hours)))

    # reports → repo docs/OSMFresh when possible
    here = Path(__file__).resolve().parent
    reports_dir = here.parents[2] / "docs" / "OSMFresh"
    if not reports_dir.parent.exists():
        reports_dir = Path("docs") / "OSMFresh"

    result = update_runner.run_all(
        connection=settings.connection_params(),
        schema=settings.schema or DEFAULTS["schema"],
        area_name=settings.area_name,
        bbox_table=settings.bbox_table,
        area_table=settings.area_table,
        power_table=settings.power_table,
        streets_table=settings.streets_table,
        update_bbox=update_bbox,
        update_area=update_area,
        update_power=update_power,
        update_streets=update_streets,
        overpass_url=settings.overpass_url,
        overpass_timeout_s=settings.overpass_timeout_s,
        use_mirrors=settings.use_overpass_mirrors,
        include_buildings=settings.include_buildings,
        bbox_buffer_deg=settings.bbox_buffer_deg,
        reports_dir=reports_dir,
        resume=resume,
        resume_ttl_hours=ttl,
        clear_checkpoint=clear_checkpoint,
    )
    print("---")
    for item in result["results"]:
        print(f"  {item['schema']}.{item['table']}: {item['inserted']} rows")
    print(f"Summary: {result['summary']}")


if __name__ == "__main__":
    main()
