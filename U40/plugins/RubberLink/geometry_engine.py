# -*- coding: utf-8 -*-
"""Geometry helpers — stub for v0.3+."""

from qgis.core import QgsGeometry, QgsPointXY


class GeometryEngine:
    def vertex_count(self, geom: QgsGeometry) -> int:
        if geom is None or geom.isEmpty():
            return 0
        return len(list(geom.vertices()))

    def vertex_at(self, geom: QgsGeometry, index: int) -> QgsPointXY:
        pts = list(geom.vertices())
        v = pts[index]
        return QgsPointXY(v.x(), v.y())

    def set_vertex(self, geom: QgsGeometry, index: int, point: QgsPointXY) -> QgsGeometry:
        """Return a copy of geom with vertex `index` moved to `point`.

        Not used in v0.1 — implemented as a sketch for v0.3.
        """
        clone = QgsGeometry(geom)
        # QgsGeometry.moveVertex(x, y, vertex_index)
        clone.moveVertex(point.x(), point.y(), index)
        return clone

    def changed_vertex_indices(self, old_geom: QgsGeometry, new_geom: QgsGeometry, tol: float):
        """Compare vertices; return indices that moved more than tol. Stub for v0.4."""
        old_pts = list(old_geom.vertices()) if old_geom else []
        new_pts = list(new_geom.vertices()) if new_geom else []
        n = min(len(old_pts), len(new_pts))
        changed = []
        for i in range(n):
            dx = old_pts[i].x() - new_pts[i].x()
            dy = old_pts[i].y() - new_pts[i].y()
            if (dx * dx + dy * dy) ** 0.5 > tol:
                changed.append(i)
        return changed
