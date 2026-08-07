# -*- coding: utf-8 -*-
"""OSM element → MultiPolygon WKT helpers."""

from __future__ import annotations

from typing import Any

# ~1 м в градусах — точки OSM → MultiPolygon для QGIS.
POINT_HALF_SIZE_DEG = 1e-5
LINE_HALF_WIDTH_DEG = 1e-5


def multipolygon_wkt_from_point(lon: float, lat: float) -> str:
    h = POINT_HALF_SIZE_DEG
    ring = (
        f"{lon - h} {lat - h}, {lon + h} {lat - h}, "
        f"{lon + h} {lat + h}, {lon - h} {lat + h}, {lon - h} {lat - h}"
    )
    return f"MULTIPOLYGON((({ring})))"


def multipolygon_wkt_from_ring(coords: list[tuple[float, float]]) -> str | None:
    if len(coords) < 4:
        return None
    if coords[0] != coords[-1]:
        coords = coords + [coords[0]]
    coord_text = ", ".join(f"{lon} {lat}" for lon, lat in coords)
    return f"MULTIPOLYGON((({coord_text})))"


def multipolygon_wkt_from_linestring(coords: list[tuple[float, float]]) -> str | None:
    if len(coords) < 2:
        return None
    w = LINE_HALF_WIDTH_DEG
    left: list[tuple[float, float]] = []
    right: list[tuple[float, float]] = []
    for lon, lat in coords:
        left.append((lon - w, lat - w))
        right.append((lon + w, lat + w))
    ring = left + list(reversed(right))
    ring.append(ring[0])
    return multipolygon_wkt_from_ring(ring)


def geometry_wkt_from_points(points: list[dict[str, Any]], *, allow_linestring: bool = False) -> str | None:
    if len(points) < 2:
        return None
    coords = [(float(point["lon"]), float(point["lat"])) for point in points]
    if len(coords) >= 4 and coords[0] == coords[-1]:
        return multipolygon_wkt_from_ring(coords)
    if allow_linestring:
        return multipolygon_wkt_from_linestring(coords)
    return multipolygon_wkt_from_ring(coords)


def multilinestring_wkt(coords: list[tuple[float, float]]) -> str | None:
    if len(coords) < 2:
        return None
    coord_text = ", ".join(f"{lon} {lat}" for lon, lat in coords)
    return f"MULTILINESTRING(({coord_text}))"


def tags_value(tags: dict[str, Any], *keys: str) -> str | None:
    for key in keys:
        value = tags.get(key)
        if value not in (None, ""):
            return str(value)
    return None


def house_as_int(value: str | None) -> int | None:
    if not value:
        return None
    digits = "".join(ch for ch in value if ch.isdigit())
    return int(digits) if digits else None
