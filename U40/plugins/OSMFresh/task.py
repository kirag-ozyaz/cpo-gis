# -*- coding: utf-8 -*-
"""Background QgsTask for OSMFresh update."""

from __future__ import annotations

from pathlib import Path
from typing import Any

from qgis.core import QgsTask
from qgis.PyQt.QtCore import pyqtSignal


class OsmFreshUpdateTask(QgsTask):
    """Runs update_runner.run_all off the UI thread."""

    log_message = pyqtSignal(str)

    def __init__(self, options: dict[str, Any], description: str = "OSMFresh update"):
        super().__init__(description, QgsTask.CanCancel)
        self.options = options
        self.result: dict[str, Any] | None = None
        self.error: str | None = None

    def _log(self, message: str) -> None:
        self.log_message.emit(message)

    def run(self) -> bool:
        try:
            from .update_runner import run_all

            opts = dict(self.options)
            reports_dir = opts.get("reports_dir")
            if reports_dir is not None and not isinstance(reports_dir, Path):
                opts["reports_dir"] = Path(reports_dir)

            self.result = run_all(
                **opts,
                log=self._log,
                should_cancel=self.isCanceled,
            )
            return True
        except Exception as exc:  # noqa: BLE001 — surface to UI
            self.error = str(exc)
            self._log(f"ERROR: {exc}")
            return False

    def finished(self, result: bool) -> None:
        if result and self.result is not None:
            self._log("Готово.")
        elif self.error:
            self._log(f"Сбой: {self.error}")
