# -*- coding: utf-8 -*-
"""Defaults and QgsSettings for OSMFresh."""

from __future__ import annotations

import os
from typing import Any

DEFAULTS = {
    "host": os.environ.get("PGHOST", "192.168.1.33"),
    "port": os.environ.get("PGPORT", "5432"),
    "dbname": os.environ.get("PGDATABASE", "U10"),
    "user": os.environ.get("PGUSER", "postgres"),
    "password": os.environ.get("PGPASSWORD", "psql"),
    "schema": os.environ.get("OSM_FRESH_SCHEMA", "OSMFresh"),
    "bbox_table": os.environ.get("OSM_FRESH_TABLE", "MapObjectOSM"),
    "area_table": os.environ.get("OSM_AREA_TABLE", "MapObjectOSM_UlyanovskOblast"),
    "power_table": os.environ.get("OSM_POWER_TABLE", "PowerObjectsOSM"),
    "streets_table": os.environ.get("OSM_STREETS_TABLE", "StreetsOSM"),
    "area_name": os.environ.get("OSM_AREA_NAME", "Ульяновская область"),
    "overpass_url": os.environ.get("OVERPASS_URL", "https://lz4.overpass-api.de/api/interpreter"),
    "overpass_timeout_s": int(os.environ.get("OVERPASS_TIMEOUT_S", "300")),
    "use_overpass_mirrors": os.environ.get("OSM_USE_MIRRORS", "1") == "1",
    "bbox_buffer_deg": float(os.environ.get("OSM_BBOX_BUFFER_DEG", "0.01")),
    "include_buildings": os.environ.get("OSM_INCLUDE_BUILDINGS", "1") == "1",
    "network_schema": "NetworkElectric",
    "cable_tables": ("LineCable", "LineCable6", "LineCable04"),
    "update_bbox": True,
    "update_area": True,
    "update_power": True,
    "update_streets": True,
    "resume_enabled": os.environ.get("OSM_RESUME", "1") == "1",
    "resume_ttl_hours": float(os.environ.get("OSM_RESUME_TTL_HOURS", "24")),
}


class Settings:
    GROUP = "OSMFresh"

    def __init__(self):
        self.host = DEFAULTS["host"]
        self.port = str(DEFAULTS["port"])
        self.dbname = DEFAULTS["dbname"]
        self.user = DEFAULTS["user"]
        self.password = DEFAULTS["password"]
        self.schema = DEFAULTS["schema"]
        self.bbox_table = DEFAULTS["bbox_table"]
        self.area_table = DEFAULTS["area_table"]
        self.power_table = DEFAULTS["power_table"]
        self.streets_table = DEFAULTS["streets_table"]
        self.area_name = DEFAULTS["area_name"]
        self.overpass_url = DEFAULTS["overpass_url"]
        self.overpass_timeout_s = int(DEFAULTS["overpass_timeout_s"])
        self.use_overpass_mirrors = bool(DEFAULTS["use_overpass_mirrors"])
        self.bbox_buffer_deg = float(DEFAULTS["bbox_buffer_deg"])
        self.include_buildings = bool(DEFAULTS["include_buildings"])
        self.network_schema = DEFAULTS["network_schema"]
        self.cable_tables = list(DEFAULTS["cable_tables"])
        self.update_bbox = True
        self.update_area = True
        self.update_power = True
        self.update_streets = True
        self.resume_enabled = bool(DEFAULTS["resume_enabled"])
        self.resume_ttl_hours = float(DEFAULTS["resume_ttl_hours"])
        self.load()

    def connection_params(self) -> dict[str, Any]:
        return {
            "host": self.host,
            "port": int(self.port),
            "dbname": self.dbname,
            "user": self.user,
            "password": self.password,
            "connect_timeout": 10,
        }

    def load(self):
        try:
            from qgis.core import QgsSettings
        except ImportError:
            return
        s = QgsSettings()
        s.beginGroup(self.GROUP)
        self.host = s.value("host", self.host)
        self.port = str(s.value("port", self.port))
        self.dbname = s.value("dbname", self.dbname)
        self.user = s.value("user", self.user)
        self.password = s.value("password", self.password)
        self.schema = s.value("schema", self.schema)
        self.bbox_table = s.value("bbox_table", self.bbox_table)
        self.area_table = s.value("area_table", self.area_table)
        self.power_table = s.value("power_table", self.power_table)
        self.streets_table = s.value("streets_table", self.streets_table)
        self.area_name = s.value("area_name", self.area_name)
        self.overpass_url = s.value("overpass_url", self.overpass_url)
        self.overpass_timeout_s = int(s.value("overpass_timeout_s", self.overpass_timeout_s))
        self.use_overpass_mirrors = s.value("use_overpass_mirrors", self.use_overpass_mirrors) in (
            True,
            "true",
            "1",
            1,
        )
        self.bbox_buffer_deg = float(s.value("bbox_buffer_deg", self.bbox_buffer_deg))
        self.include_buildings = s.value("include_buildings", self.include_buildings) in (
            True,
            "true",
            "1",
            1,
        )
        self.update_bbox = s.value("update_bbox", True) in (True, "true", "1", 1)
        self.update_area = s.value("update_area", True) in (True, "true", "1", 1)
        self.update_power = s.value("update_power", True) in (True, "true", "1", 1)
        self.update_streets = s.value("update_streets", True) in (True, "true", "1", 1)
        self.resume_enabled = s.value("resume_enabled", self.resume_enabled) in (True, "true", "1", 1)
        self.resume_ttl_hours = float(s.value("resume_ttl_hours", self.resume_ttl_hours))
        s.endGroup()

    def save(self):
        try:
            from qgis.core import QgsSettings
        except ImportError:
            return
        s = QgsSettings()
        s.beginGroup(self.GROUP)
        s.setValue("host", self.host)
        s.setValue("port", self.port)
        s.setValue("dbname", self.dbname)
        s.setValue("user", self.user)
        s.setValue("password", self.password)
        s.setValue("schema", self.schema)
        s.setValue("bbox_table", self.bbox_table)
        s.setValue("area_table", self.area_table)
        s.setValue("power_table", self.power_table)
        s.setValue("streets_table", self.streets_table)
        s.setValue("area_name", self.area_name)
        s.setValue("overpass_url", self.overpass_url)
        s.setValue("overpass_timeout_s", self.overpass_timeout_s)
        s.setValue("use_overpass_mirrors", self.use_overpass_mirrors)
        s.setValue("bbox_buffer_deg", self.bbox_buffer_deg)
        s.setValue("include_buildings", self.include_buildings)
        s.setValue("update_bbox", self.update_bbox)
        s.setValue("update_area", self.update_area)
        s.setValue("update_power", self.update_power)
        s.setValue("update_streets", self.update_streets)
        s.setValue("resume_enabled", self.resume_enabled)
        s.setValue("resume_ttl_hours", self.resume_ttl_hours)
        s.endGroup()
