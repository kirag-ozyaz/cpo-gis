# -*- coding: utf-8 -*-
"""Sync engine v0.1: subscribe to geometry edits; real sync comes later."""

from functools import partial

from qgis.core import Qgis, QgsMessageLog, QgsWkbTypes

from .geometry_engine import GeometryEngine
from .search_engine import SearchEngine, _is_point_or_line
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
        networks = self.settings.resolve_layers()
        self.search.rebuild_indexes()

        found = []
        missing = []
        for net in networks:
            support_name = net["support"].name() if net["support"] else "—"
            line_names = ", ".join(l.name() for l in net["lines"]) or "—"
            if net["support"] is None or not net["lines"]:
                missing.append(f"{net['label']}: опоры={support_name}, линии={line_names}")
            else:
                found.append(f"{net['label']}: {support_name} ↔ {line_names}")

        if found:
            self._log("RubberLink enabled — " + "; ".join(found))
        else:
            self._log("RubberLink enabled — нет найденных пар слоёв", Qgis.Warning)
        for msg in missing:
            self._log(f"Неполная пара: {msg}", Qgis.Warning)

        for layer in self.settings.managed_layers():
            if not _is_point_or_line(layer):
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
        #         partners = self.settings.partner_line_layers(layer)
        #         self._sync_support(layer, fid, geom, partners)
        #     elif gtype == QgsWkbTypes.LineGeometry:
        #         support = self.settings.partner_support_layer(layer)
        #         self._sync_line(layer, fid, geom, support)

    def _sync_support(self, layer, fid, geom, line_layers):
        """v0.3: move matching line vertices to the support point."""
        raise NotImplementedError

    def _sync_line(self, layer, fid, geom, support_layer):
        """v0.4: move matching support (and cascade other lines)."""
        raise NotImplementedError

    def _log(self, message, level=Qgis.Info):
        QgsMessageLog.logMessage(message, "RubberLink", level)
        print(f"[RubberLink] {message}")
