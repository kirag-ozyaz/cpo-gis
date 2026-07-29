# -*- coding: utf-8 -*-
"""Sync engine v0.1: subscribe to geometry edits; real sync comes later."""

from functools import partial

from qgis.core import Qgis, QgsMessageLog, QgsProject, QgsWkbTypes

from .geometry_engine import GeometryEngine
from .search_engine import SearchEngine
from .settings import Settings
from .sync_lock import SyncLock


class SyncEngine:
    def __init__(self, iface):
        self.iface = iface
        self.enabled = False
        self.connections = []  # list of (layer, slot)
        self.lock = SyncLock()
        self.settings = Settings()
        self.search = SearchEngine(self.settings)
        self.geometry = GeometryEngine()

    def enable(self):
        if self.enabled:
            return

        self.enabled = True
        self.search.rebuild_indexes()
        self._log("RubberLink enabled")

        for layer in QgsProject.instance().mapLayers().values():
            if not hasattr(layer, "isSpatial") or not layer.isSpatial():
                continue
            if layer.geometryType() not in (
                QgsWkbTypes.PointGeometry,
                QgsWkbTypes.LineGeometry,
            ):
                continue

            slot = partial(self.geometry_changed, layer)
            try:
                layer.geometryChanged.connect(slot)
                self.connections.append((layer, slot))
            except Exception as exc:
                self._log(f"Skip layer {layer.name()}: {exc}", Qgis.Warning)

    def disable(self):
        if not self.enabled:
            return

        self.enabled = False
        self._log("RubberLink disabled")

        for layer, slot in self.connections:
            try:
                layer.geometryChanged.disconnect(slot)
            except Exception:
                pass
        self.connections.clear()

    def geometry_changed(self, layer, fid, geom):
        if not self.enabled or self.lock.busy:
            return

        gtype = layer.geometryType()
        name = layer.name()
        self._log(f"Geometry changed layer={name!r} fid={fid} type={gtype}")

        # --- placeholders for later versions ---
        # with self.lock:
        #     if gtype == QgsWkbTypes.PointGeometry:
        #         self._sync_support(layer, fid, geom)
        #     elif gtype == QgsWkbTypes.LineGeometry:
        #         self._sync_line(layer, fid, geom)

    def _sync_support(self, layer, fid, geom):
        """v0.3: move matching line vertices to the support point."""
        raise NotImplementedError

    def _sync_line(self, layer, fid, geom):
        """v0.4: move matching support (and cascade other lines)."""
        raise NotImplementedError

    def _log(self, message, level=Qgis.Info):
        QgsMessageLog.logMessage(message, "RubberLink", level)
        print(f"[RubberLink] {message}")
