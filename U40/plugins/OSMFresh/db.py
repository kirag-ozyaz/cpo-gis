# -*- coding: utf-8 -*-
"""PostgreSQL connection helper (psycopg3 or psycopg2)."""

from __future__ import annotations

from typing import Any

_PSYCOPG = None
psycopg = None
_sql_mod = None


def _ensure_driver():
    global _PSYCOPG, psycopg, _sql_mod
    if _PSYCOPG is not None:
        return
    try:
        import psycopg as _psycopg
        from psycopg import sql as _sql

        psycopg = _psycopg
        _sql_mod = _sql
        _PSYCOPG = 3
        return
    except ImportError:
        pass
    try:
        import psycopg2 as _psycopg
        from psycopg2 import sql as _sql  # type: ignore

        psycopg = _psycopg
        _sql_mod = _sql
        _PSYCOPG = 2
        return
    except ImportError as exc:
        raise ImportError(
            "Нужен пакет psycopg (v3) или psycopg2. "
            'Установите: pip install "psycopg[binary]" '
            "или используйте Python из QGIS, где часто уже есть psycopg2."
        ) from exc


class _SqlProxy:
    """Lazy access to psycopg.sql after driver load."""

    def __getattr__(self, name: str):
        _ensure_driver()
        return getattr(_sql_mod, name)


sql = _SqlProxy()


def connect(params: dict[str, Any]):
    """Open connection. params: host, port, dbname, user, password, connect_timeout."""
    _ensure_driver()
    kwargs = {
        "host": params["host"],
        "port": int(params["port"]),
        "dbname": params["dbname"],
        "user": params["user"],
        "password": params["password"],
        "connect_timeout": int(params.get("connect_timeout", 10)),
    }
    return psycopg.connect(**kwargs)


def execute(conn, query, params=None):
    _ensure_driver()
    if _PSYCOPG == 3:
        if params is None:
            return conn.execute(query)
        return conn.execute(query, params)
    with conn.cursor() as cur:
        if params is None:
            cur.execute(query)
        else:
            cur.execute(query, params)
        return cur


def fetch_one(conn, query, params=None):
    _ensure_driver()
    if _PSYCOPG == 3:
        cur = conn.execute(query) if params is None else conn.execute(query, params)
        return cur.fetchone()
    with conn.cursor() as cur:
        if params is None:
            cur.execute(query)
        else:
            cur.execute(query, params)
        return cur.fetchone()


def executemany(conn, query, rows):
    _ensure_driver()
    with conn.cursor() as cur:
        cur.executemany(query, rows)


__all__ = ["sql", "connect", "execute", "fetch_one", "executemany", "psycopg", "_ensure_driver"]
