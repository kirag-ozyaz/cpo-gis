# -*- coding: utf-8 -*-
"""QGIS plugin entry point (temporary scaffold in docs/RubberLink)."""


def classFactory(iface):
    from .plugin import RubberLinkPlugin

    return RubberLinkPlugin(iface)
