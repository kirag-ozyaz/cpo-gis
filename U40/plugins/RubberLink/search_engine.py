# -*- coding: utf-8 -*-
"""Spatial search — stub for v0.2+ (indexes + tolerance match)."""

from qgis.core import QgsMapLayer, QgsSpatialIndex, QgsWkbTypes


def _is_point_or_line(layer):
    """True only for vector point/line layers (skip rasters, meshes, etc.)."""
    if layer.type() != QgsMapLayer.VectorLayer:
        return False
    if not layer.isSpatial():
        return False
    return layer.geometryType() in (
        QgsWkbTypes.PointGeometry,
        QgsWkbTypes.LineGeometry,
    )


class SearchEngine:
    def __init__(self, settings):
        self.settings = settings
        self._indexes = {}  # layer_id -> QgsSpatialIndex

    def rebuild_indexes(self):
        """Build spatial indexes only for configured network layers."""
        self._indexes.clear()
        for layer in self.settings.managed_layers():
            if not _is_point_or_line(layer):
                continue
            try:
                self._indexes[layer.id()] = QgsSpatialIndex(layer.getFeatures())
            except Exception:
                pass

    def index_for(self, layer):
        return self._indexes.get(layer.id())

    def find_points_near(self, point_layer, x, y, tol):
        """v0.2+: return feature ids of points within tol of (x, y)."""
        idx = self.index_for(point_layer)
        if idx is None:
            return []
        # rect search then refine by distance — filled in v0.2
        return []

    def find_line_vertices_near(self, line_layer, x, y, tol):
        """v0.2+: return list of (fid, vertex_index) near (x, y)."""
        return []
