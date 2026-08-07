# -*- coding: utf-8 -*-
"""QGIS plugin entry point (U40/plugins/RubberLink)."""


def classFactory(iface):
    from .plugin import RubberLinkPlugin

    return RubberLinkPlugin(iface)
