# -*- coding: utf-8 -*-
"""QGIS plugin entry point (U40/plugins/OSMFresh)."""


def classFactory(iface):
    from .plugin import OSMFreshPlugin

    return OSMFreshPlugin(iface)
