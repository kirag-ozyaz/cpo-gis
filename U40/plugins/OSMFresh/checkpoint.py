# -*- coding: utf-8 -*-
"""Resume / checkpoint for OSMFresh updates after Overpass failures."""

from __future__ import annotations

import datetime as dt
import gzip
import hashlib
import json
from pathlib import Path
from typing import Any, Callable

LogFn = Callable[[str], None]


def _now() -> dt.datetime:
    return dt.datetime.now().astimezone()


def fingerprint(options: dict[str, Any]) -> str:
    """Identify a run; mismatch → start over (settings changed)."""
    keys = (
        "schema",
        "area_name",
        "bbox_table",
        "area_table",
        "power_table",
        "streets_table",
        "update_bbox",
        "update_area",
        "update_power",
        "update_streets",
        "include_buildings",
        "overpass_url",
    )
    payload = {k: options.get(k) for k in keys}
    raw = json.dumps(payload, sort_keys=True, ensure_ascii=False)
    return hashlib.sha256(raw.encode("utf-8")).hexdigest()[:16]


class CheckpointStore:
    """JSON + gzip caches under reports_dir/checkpoint/."""

    def __init__(self, base_dir: Path, *, ttl_hours: float = 24.0, log: LogFn | None = None):
        self.base_dir = Path(base_dir)
        self.dir = self.base_dir / "checkpoint"
        self.state_path = self.dir / "state.json"
        self.ttl_hours = float(ttl_hours)
        self.log = log
        self.state: dict[str, Any] | None = None

    def _emit(self, message: str) -> None:
        if self.log:
            self.log(message)

    def clear(self) -> None:
        if self.dir.exists():
            for path in self.dir.glob("*"):
                try:
                    path.unlink()
                except OSError:
                    pass
        self.state = None
        self._emit("Чекпоинт сброшен.")

    def load(self) -> dict[str, Any] | None:
        if not self.state_path.exists():
            return None
        try:
            self.state = json.loads(self.state_path.read_text(encoding="utf-8"))
            return self.state
        except (OSError, json.JSONDecodeError) as exc:
            self._emit(f"Чекпоинт повреждён ({exc}) — начинаем заново.")
            self.clear()
            return None

    def save(self) -> None:
        if self.state is None:
            return
        self.dir.mkdir(parents=True, exist_ok=True)
        self.state_path.write_text(
            json.dumps(self.state, ensure_ascii=False, indent=2),
            encoding="utf-8",
        )

    def is_expired(self, state: dict[str, Any] | None = None) -> bool:
        state = state or self.state
        if not state:
            return True
        try:
            started = dt.datetime.fromisoformat(state["started_at"])
        except (KeyError, ValueError):
            return True
        ttl = float(state.get("ttl_hours", self.ttl_hours))
        age_h = (_now() - started).total_seconds() / 3600.0
        return age_h > ttl

    def status_text(self) -> str:
        state = self.load()
        if not state:
            return "Чекпоинта нет."
        if self.is_expired(state):
            return (
                f"Чекпоинт устарел (начат {state.get('started_at')}, "
                f"срок {state.get('ttl_hours')} ч) — при запуске начнём заново."
            )
        done = ", ".join(state.get("completed") or []) or "—"
        cur = state.get("in_progress") or {}
        step = cur.get("step") or "—"
        parts = cur.get("done_queries") or []
        return (
            f"Активный чекпоинт с {state.get('started_at')}, "
            f"срок {state.get('ttl_hours')} ч. "
            f"Готово: [{done}]. В работе: {step} "
            f"({len(parts)} частей)."
        )

    def begin_or_resume(
        self,
        *,
        fp: str,
        planned: list[str],
        resume: bool,
    ) -> dict[str, Any]:
        """Return active state; create new if missing/expired/mismatch/resume=False."""
        existing = self.load() if resume else None
        if existing and not resume:
            self.clear()
            existing = None

        if existing:
            if self.is_expired(existing):
                self._emit(
                    f"Срок дозагрузки истёк ({existing.get('ttl_hours')} ч) — полный перезапуск."
                )
                self.clear()
                existing = None
            elif existing.get("fingerprint") != fp:
                self._emit("Параметры запуска изменились — чекпоинт сброшен.")
                self.clear()
                existing = None
            elif existing.get("planned") != planned:
                self._emit("Набор таблиц изменился — чекпоинт сброшен.")
                self.clear()
                existing = None

        if existing:
            self.state = existing
            self._emit(
                f"Продолжаем с чекпоинта от {existing.get('started_at')} "
                f"(готово: {existing.get('completed') or []})."
            )
            return existing

        self.dir.mkdir(parents=True, exist_ok=True)
        self.state = {
            "started_at": _now().isoformat(timespec="seconds"),
            "ttl_hours": self.ttl_hours,
            "fingerprint": fp,
            "planned": list(planned),
            "completed": [],
            "results": {},
            "in_progress": None,
        }
        self.save()
        self._emit(f"Новый чекпоинт, срок дозагрузки {self.ttl_hours:g} ч.")
        return self.state

    def is_step_done(self, step_id: str) -> bool:
        return bool(self.state and step_id in (self.state.get("completed") or []))

    def get_step_result(self, step_id: str) -> dict[str, Any] | None:
        if not self.state:
            return None
        return (self.state.get("results") or {}).get(step_id)

    def mark_step_done(self, step_id: str, result: dict[str, Any]) -> None:
        if self.state is None:
            return
        completed = list(self.state.get("completed") or [])
        if step_id not in completed:
            completed.append(step_id)
        self.state["completed"] = completed
        results = dict(self.state.get("results") or {})
        # store light summary only
        results[step_id] = {
            "schema": result.get("schema"),
            "table": result.get("table"),
            "downloaded": result.get("downloaded"),
            "inserted": result.get("inserted"),
            "elapsed_s": result.get("elapsed_s"),
            "report": result.get("report"),
            "from_checkpoint": True,
        }
        self.state["results"] = results
        self.state["in_progress"] = None
        cache = self._cache_path(step_id)
        if cache.exists():
            try:
                cache.unlink()
            except OSError:
                pass
        self.save()
        self._emit(f"Шаг «{step_id}» сохранён в чекпоинте.")

    def _cache_path(self, step_id: str) -> Path:
        safe = "".join(ch if ch.isalnum() or ch in "-_" else "_" for ch in step_id)
        return self.dir / f"{safe}_parts.json.gz"

    def load_query_progress(self, step_id: str) -> tuple[list[str], list[list[dict[str, Any]]]]:
        if not self.state:
            return [], []
        cur = self.state.get("in_progress") or {}
        if cur.get("step") != step_id:
            return [], []
        done = list(cur.get("done_queries") or [])
        cache = self._cache_path(step_id)
        batches: list[list[dict[str, Any]]] = []
        if cache.exists():
            try:
                with gzip.open(cache, "rt", encoding="utf-8") as fh:
                    batches = json.load(fh)
            except (OSError, json.JSONDecodeError, TypeError):
                batches = []
                done = []
        # align lengths
        if len(batches) != len(done):
            n = min(len(batches), len(done))
            batches, done = batches[:n], done[:n]
        return done, batches

    def save_query_part(
        self,
        step_id: str,
        query_name: str,
        elements: list[dict[str, Any]],
        *,
        done_queries: list[str],
        batches: list[list[dict[str, Any]]],
    ) -> None:
        if self.state is None:
            return
        self.dir.mkdir(parents=True, exist_ok=True)
        self.state["in_progress"] = {
            "step": step_id,
            "done_queries": list(done_queries),
            "updated_at": _now().isoformat(timespec="seconds"),
        }
        cache = self._cache_path(step_id)
        with gzip.open(cache, "wt", encoding="utf-8") as fh:
            json.dump(batches, fh, ensure_ascii=False)
        self.save()

    def finish_success(self) -> None:
        """Full run completed — drop checkpoint."""
        self.clear()
        self._emit("Все шаги завершены — чекпоинт удалён.")


def download_with_checkpoint(
    store: CheckpointStore | None,
    step_id: str,
    named_queries: list[tuple[str, str]],
    *,
    url: str,
    timeout_s: int,
    use_mirrors: bool = True,
    log: LogFn | None = None,
    should_cancel: Callable[[], bool] | None = None,
) -> list[dict[str, Any]]:
    """Sequential Overpass with optional per-query checkpoint."""
    from . import overpass as op

    resume_done: list[str] = []
    resume_batches: list[list[dict[str, Any]]] = []
    if store is not None:
        resume_done, resume_batches = store.load_query_progress(step_id)

    def on_part_done(name, elements, done_queries, batches):
        if store is not None:
            store.save_query_part(
                step_id,
                name,
                elements,
                done_queries=done_queries,
                batches=batches,
            )

    return op.download_overpass_sequential(
        named_queries,
        url=url,
        timeout_s=timeout_s,
        use_mirrors=use_mirrors,
        log=log,
        should_cancel=should_cancel,
        resume_done=resume_done,
        resume_batches=resume_batches,
        on_part_done=on_part_done if store is not None else None,
    )
