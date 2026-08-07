# -*- coding: utf-8 -*-
"""User settings — layer pairs for Electric + Street Lighting (УО)."""

from qgis.core import QgsMapLayer, QgsProject, QgsSettings, QgsWkbTypes


# Пары «опоры ↔ линии» по именам слоёв в u40.qgs
DEFAULT_NETWORKS = (
    {
        "id": "electric",
        "label": "Электросеть",
        "support_names": ("Опоры",),
        "line_names": ("Воздушные линии",),
        # запасной поиск по имени таблицы PostGIS
        "support_tables": ("PillarsAirCable",),
        "line_tables": ("AirCable",),
    },
    {
        "id": "street_lighting",
        "label": "Уличное освещение",
        "support_names": ("Опоры УО",),
        "line_names": ("Воздушные линии УО",),
        "support_tables": ("PillarsAirCableUON",),
        "line_tables": ("AirCableUO",),
    },
)


def _source_has_table(layer, table_names):
    src = (layer.source() or "").lower()
    for name in table_names:
        needle = name.lower()
        if f".{needle}" in src or f'"{needle}"' in src or f"/{needle}" in src:
            return True
    return False


class Settings:
    GROUP = "RubberLink"

    def __init__(self):
        self.tolerance = 0.01  # map units; typically meters / degrees
        self.search_mode = "coordinates"  # later: "relation_table"
        self.debug = True
        self.networks = [dict(n) for n in DEFAULT_NETWORKS]
        self.load()

    def load(self):
        s = QgsSettings()
        s.beginGroup(self.GROUP)
        self.tolerance = float(s.value("tolerance", self.tolerance))
        self.search_mode = s.value("search_mode", self.search_mode)
        self.debug = s.value("debug", self.debug) in (True, "true", "1", 1)
        s.endGroup()

    def save(self):
        s = QgsSettings()
        s.beginGroup(self.GROUP)
        s.setValue("tolerance", self.tolerance)
        s.setValue("search_mode", self.search_mode)
        s.setValue("debug", self.debug)
        s.endGroup()

    def resolve_layers(self, project=None):
        """
        Найти в проекте слои по парам сетей.
        Возвращает list[dict]: id, label, support (layer|None), lines (list[layer]).
        """
        project = project or QgsProject.instance()
        by_name = {}
        for layer in project.mapLayers().values():
            if layer.type() != QgsMapLayer.VectorLayer:
                continue
            by_name.setdefault(layer.name(), []).append(layer)

        resolved = []
        for net in self.networks:
            support = None
            for name in net["support_names"]:
                candidates = by_name.get(name, [])
                if candidates:
                    support = candidates[0]
                    break
            if support is None:
                for layer in project.mapLayers().values():
                    if layer.type() != QgsMapLayer.VectorLayer:
                        continue
                    if layer.geometryType() != QgsWkbTypes.PointGeometry:
                        continue
                    if _source_has_table(layer, net["support_tables"]):
                        support = layer
                        break

            lines = []
            for name in net["line_names"]:
                lines.extend(by_name.get(name, []))
            if not lines:
                for layer in project.mapLayers().values():
                    if layer.type() != QgsMapLayer.VectorLayer:
                        continue
                    if layer.geometryType() != QgsWkbTypes.LineGeometry:
                        continue
                    if _source_has_table(layer, net["line_tables"]):
                        lines.append(layer)

            resolved.append(
                {
                    "id": net["id"],
                    "label": net["label"],
                    "support": support,
                    "lines": lines,
                }
            )
        return resolved

    def managed_layers(self, project=None):
        """Все слои (опоры + линии), которыми управляет RubberLink."""
        layers = []
        seen = set()
        for net in self.resolve_layers(project):
            if net["support"] is not None and net["support"].id() not in seen:
                layers.append(net["support"])
                seen.add(net["support"].id())
            for line in net["lines"]:
                if line.id() not in seen:
                    layers.append(line)
                    seen.add(line.id())
        return layers

    def partner_line_layers(self, support_layer, project=None):
        for net in self.resolve_layers(project):
            if net["support"] is not None and net["support"].id() == support_layer.id():
                return net["lines"]
        return []

    def partner_support_layer(self, line_layer, project=None):
        for net in self.resolve_layers(project):
            for line in net["lines"]:
                if line.id() == line_layer.id():
                    return net["support"]
        return None
