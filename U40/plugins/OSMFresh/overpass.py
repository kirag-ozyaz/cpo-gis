# -*- coding: utf-8 -*-
"""Overpass API queries and download."""

from __future__ import annotations

import json
import time
import urllib.error
import urllib.parse
import urllib.request
from typing import Any, Callable

# (отображаемое имя, URL) — список для выбора в UI
OVERPASS_SERVERS: tuple[tuple[str, str], ...] = (
    ("lz4.overpass-api.de (рекомендуется)", "https://lz4.overpass-api.de/api/interpreter"),
    ("z.overpass-api.de", "https://z.overpass-api.de/api/interpreter"),
    ("overpass-api.de (основной, часто 504)", "https://overpass-api.de/api/interpreter"),
    ("overpass.kumi.systems", "https://overpass.kumi.systems/api/interpreter"),
    ("overpass.private.coffee", "https://overpass.private.coffee/api/interpreter"),
)

DEFAULT_MIRRORS = tuple(url for _, url in OVERPASS_SERVERS)

# HTTP-коды, при которых имеет смысл сменить зеркало / повторить.
RETRYABLE_HTTP = {408, 429, 502, 503, 504}

PAUSE_BETWEEN_QUERIES_S = 1.5


def server_label_for_url(url: str) -> str:
    for label, server_url in OVERPASS_SERVERS:
        if server_url == url:
            return label
    return url


def address_queries_bbox(
    bbox: tuple[float, float, float, float],
    *,
    timeout_s: int,
    include_buildings: bool,
) -> list[tuple[str, str]]:
    """Несколько лёгких запросов вместо одного тяжёлого union."""
    south, west, north, east = bbox
    bbox_text = f"{south},{west},{north},{east}"
    parts: list[tuple[str, str]] = [
        (
            "addr:housenumber",
            f"""
            [out:json][timeout:{timeout_s}];
            nwr["addr:housenumber"]({bbox_text});
            out tags geom;
            """,
        ),
        (
            "addr:street",
            f"""
            [out:json][timeout:{timeout_s}];
            nwr["addr:street"]({bbox_text});
            out tags geom;
            """,
        ),
        (
            "addr:road",
            f"""
            [out:json][timeout:{timeout_s}];
            nwr["addr:road"]({bbox_text});
            out tags geom;
            """,
        ),
        (
            "addr:place",
            f"""
            [out:json][timeout:{timeout_s}];
            nwr["addr:place"]({bbox_text});
            out tags geom;
            """,
        ),
    ]
    if include_buildings:
        parts.append(
            (
                "building",
                f"""
                [out:json][timeout:{timeout_s}];
                nwr["building"]({bbox_text});
                out tags geom;
                """,
            )
        )
    return parts


def address_queries_area(
    area_name: str,
    *,
    timeout_s: int,
    include_buildings: bool,
) -> list[tuple[str, str]]:
    escaped = area_name.replace('"', '\\"')
    area_preamble = f'area["boundary"="administrative"]["name"="{escaped}"]->.searchArea;'
    parts: list[tuple[str, str]] = [
        (
            "addr:housenumber",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            nwr["addr:housenumber"](area.searchArea);
            out tags geom;
            """,
        ),
        (
            "addr:street",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            nwr["addr:street"](area.searchArea);
            out tags geom;
            """,
        ),
        (
            "addr:road",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            nwr["addr:road"](area.searchArea);
            out tags geom;
            """,
        ),
        (
            "addr:place",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            nwr["addr:place"](area.searchArea);
            out tags geom;
            """,
        ),
    ]
    if include_buildings:
        parts.append(
            (
                "building",
                f"""
                [out:json][timeout:{timeout_s}];
                {area_preamble}
                nwr["building"](area.searchArea);
                out tags geom;
                """,
            )
        )
    return parts


def power_queries_area(area_name: str, *, timeout_s: int) -> list[tuple[str, str]]:
    escaped = area_name.replace('"', '\\"')
    area_preamble = f'area["boundary"="administrative"]["name"="{escaped}"]->.searchArea;'
    return [
        (
            "power=substation|transformer|…",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            nwr["power"~"^(substation|transformer|plant|generator|switchgear)$"](area.searchArea);
            out tags geom;
            """,
        ),
        (
            "substation=*",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            nwr["substation"](area.searchArea);
            out tags geom;
            """,
        ),
        (
            "name~(ТП|РП|ПС|…)",
            f"""
            [out:json][timeout:{timeout_s}];
            {area_preamble}
            (
              nwr["name"~"(ТП|РП|ПС|ЦП|ПП)"](area.searchArea);
              nwr["name:ru"~"(ТП|РП|ПС|ЦП|ПП)"](area.searchArea);
            );
            out tags geom;
            """,
        ),
    ]


# Именованные дороги — по группам highway, чтобы не ловить 504.
_STREET_HIGHWAY_GROUPS: tuple[tuple[str, str], ...] = (
    ("residential|living_street", "^(residential|living_street)$"),
    ("primary|secondary|tertiary|unclassified", "^(primary|secondary|tertiary|unclassified)$"),
    ("motorway|trunk|+links", "^(motorway|trunk|motorway_link|trunk_link|primary_link|secondary_link|tertiary_link)$"),
    ("service|pedestrian|footway|path|track", "^(service|pedestrian|footway|path|track)$"),
    ("road|busway|cycleway", "^(road|busway|bus_guideway|cycleway)$"),
)


def street_queries_bbox(
    bbox: tuple[float, float, float, float],
    *,
    timeout_s: int,
) -> list[tuple[str, str]]:
    south, west, north, east = bbox
    bbox_text = f"{south},{west},{north},{east}"
    parts: list[tuple[str, str]] = []
    for label, pattern in _STREET_HIGHWAY_GROUPS:
        parts.append(
            (
                f"highway={label}",
                f"""
                [out:json][timeout:{timeout_s}];
                way["highway"~"{pattern}"]["name"]({bbox_text});
                out tags geom;
                """,
            )
        )
    return parts


def street_queries_area(area_name: str, *, timeout_s: int) -> list[tuple[str, str]]:
    escaped = area_name.replace('"', '\\"')
    area_preamble = f'area["boundary"="administrative"]["name"="{escaped}"]->.searchArea;'
    parts: list[tuple[str, str]] = []
    for label, pattern in _STREET_HIGHWAY_GROUPS:
        parts.append(
            (
                f"highway={label}",
                f"""
                [out:json][timeout:{timeout_s}];
                {area_preamble}
                way["highway"~"{pattern}"]["name"](area.searchArea);
                out tags geom;
                """,
            )
        )
    return parts


# Совместимость со старыми именами (один «толстый» запрос — не используем в engines).
def query_addresses_bbox(
    bbox: tuple[float, float, float, float],
    *,
    timeout_s: int,
    include_buildings: bool,
) -> str:
    return address_queries_bbox(bbox, timeout_s=timeout_s, include_buildings=include_buildings)[0][1]


def query_addresses_area(area_name: str, *, timeout_s: int, include_buildings: bool) -> str:
    return address_queries_area(area_name, timeout_s=timeout_s, include_buildings=include_buildings)[0][1]


def query_power_area(area_name: str, *, timeout_s: int) -> str:
    return power_queries_area(area_name, timeout_s=timeout_s)[0][1]


def _endpoint_list(primary: str, *, use_mirrors: bool) -> list[str]:
    urls: list[str] = []
    if primary:
        urls.append(primary.rstrip())
    if use_mirrors:
        for mirror in DEFAULT_MIRRORS:
            if mirror not in urls:
                urls.append(mirror)
    return urls or list(DEFAULT_MIRRORS)


def _post_once(
    query: str,
    *,
    url: str,
    timeout_s: int,
    user_agent: str,
) -> dict[str, Any]:
    payload = urllib.parse.urlencode({"data": query}).encode("utf-8")
    request = urllib.request.Request(
        url,
        data=payload,
        headers={
            "Content-Type": "application/x-www-form-urlencoded; charset=utf-8",
            "User-Agent": user_agent,
        },
        method="POST",
    )
    with urllib.request.urlopen(request, timeout=timeout_s + 60) as response:
        return json.loads(response.read().decode("utf-8"))


def download_overpass(
    query: str,
    *,
    url: str,
    timeout_s: int,
    user_agent: str = "GIS_N-OSMFresh/1.0",
    use_mirrors: bool = True,
    retries_per_url: int = 2,
    log: Callable[[str], None] | None = None,
) -> dict[str, Any]:
    """POST to Overpass; on 504/502/429 try mirrors and short backoff."""
    endpoints = _endpoint_list(url, use_mirrors=use_mirrors)
    errors: list[str] = []

    for attempt_round in range(max(1, retries_per_url)):
        for endpoint in endpoints:
            if log:
                suffix = f", попытка {attempt_round + 1}/{retries_per_url}" if retries_per_url > 1 else ""
                log(f"Overpass POST → {endpoint} (timeout={timeout_s}s{suffix})")
            try:
                return _post_once(
                    query,
                    url=endpoint,
                    timeout_s=timeout_s,
                    user_agent=user_agent,
                )
            except urllib.error.HTTPError as exc:
                msg = f"{endpoint}: HTTP {exc.code} {exc.reason}"
                errors.append(msg)
                if log:
                    log(f"  → {msg}")
                if exc.code not in RETRYABLE_HTTP:
                    raise
            except urllib.error.URLError as exc:
                msg = f"{endpoint}: {exc.reason}"
                errors.append(msg)
                if log:
                    log(f"  → {msg}")
            except TimeoutError as exc:
                msg = f"{endpoint}: timeout ({exc})"
                errors.append(msg)
                if log:
                    log(f"  → {msg}")
            except OSError as exc:
                msg = f"{endpoint}: {exc}"
                errors.append(msg)
                if log:
                    log(f"  → {msg}")

            time.sleep(2 + attempt_round * 3)

    detail = "; ".join(errors[-6:]) if errors else "неизвестная ошибка"
    raise RuntimeError(
        "Overpass не ответил (часто 504 — сервер перегружен).\n"
        "Попробуйте другой сервер из списка, снимите «здания без адреса», "
        "увеличьте timeout.\n"
        f"Детали: {detail}"
    )


def merge_elements(batches: list[list[dict[str, Any]]]) -> list[dict[str, Any]]:
    """Дедупликация по (type, id)."""
    seen: set[tuple[str, int]] = set()
    merged: list[dict[str, Any]] = []
    for elements in batches:
        for el in elements:
            key = (str(el.get("type")), int(el.get("id")))
            if key in seen:
                continue
            seen.add(key)
            merged.append(el)
    return merged


def download_overpass_sequential(
    named_queries: list[tuple[str, str]],
    *,
    url: str,
    timeout_s: int,
    use_mirrors: bool = True,
    log: Callable[[str], None] | None = None,
    should_cancel: Callable[[], bool] | None = None,
    resume_done: list[str] | None = None,
    resume_batches: list[list[dict[str, Any]]] | None = None,
    on_part_done: Callable[[str, list[dict[str, Any]], list[str], list[list[dict[str, Any]]]], None]
    | None = None,
) -> list[dict[str, Any]]:
    """Выполнить запросы по одному; умеет продолжать с уже скачанных частей."""
    done_names = list(resume_done or [])
    batches: list[list[dict[str, Any]]] = [list(b) for b in (resume_batches or [])]
    if len(batches) != len(done_names):
        n = min(len(batches), len(done_names))
        batches, done_names = batches[:n], done_names[:n]

    total = len(named_queries)
    if done_names and log:
        log(f"Дозагрузка: уже есть {len(done_names)}/{total} частей")

    for index, (name, query) in enumerate(named_queries, start=1):
        if name in done_names:
            if log:
                log(f"Запрос {index}/{total}: {name} — пропуск (уже в чекпоинте)")
            continue
        if should_cancel and should_cancel():
            raise RuntimeError("Отменено пользователем.")
        if log:
            log(f"Запрос {index}/{total}: {name}")
        data = download_overpass(
            query,
            url=url,
            timeout_s=timeout_s,
            use_mirrors=use_mirrors,
            log=log,
        )
        elements = data.get("elements") or []
        batches.append(elements)
        done_names.append(name)
        if log:
            log(f"  ← получено {len(elements)} элементов")
        if on_part_done:
            on_part_done(name, elements, list(done_names), [list(b) for b in batches])
        if index < total:
            time.sleep(PAUSE_BETWEEN_QUERIES_S)
    merged = merge_elements(batches)
    if log:
        log(f"Всего уникальных элементов после объединения: {len(merged)}")
    return merged


def format_overpass_advice(error_text: str) -> str:
    """Human hint for UI when Overpass fails."""
    low = (error_text or "").lower()
    if any(x in low for x in ("504", "502", "503", "429", "timeout", "gateway", "перегружен")):
        return (
            "\n\nЧто сделать:\n"
            "• выберите другой сервер из списка;\n"
            "• снимите «Включать здания без адреса»;\n"
            "• обновите по одной таблице;\n"
            "• увеличьте Timeout (например 600) и повторите позже."
        )
    return ""
