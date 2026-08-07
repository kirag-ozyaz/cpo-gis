# -*- coding: utf-8 -*-
"""Toolbar / menu entry for OSMFresh."""

from __future__ import annotations

import os

from qgis.PyQt.QtGui import QIcon
from qgis.PyQt.QtWidgets import QAction

from .dialog import OsmFreshDialog

_PLUGIN_DIR = os.path.dirname(__file__)
_ICON = os.path.join(_PLUGIN_DIR, "icons", "osm.svg")


class OSMFreshPlugin:
    def __init__(self, iface):
        self.iface = iface
        self.action = None
        self.dialog = None

    def initGui(self):
        self.action = QAction(
            QIcon(_ICON),
            "OSMFresh Update",
            self.iface.mainWindow(),
        )
        self.action.setToolTip("Обновить таблицы OSMFresh из Overpass")
        self.action.triggered.connect(self.show_dialog)
        self.iface.addToolBarIcon(self.action)
        self.iface.addPluginToMenu("&OSMFresh", self.action)

    def unload(self):
        if self.action is not None:
            self.iface.removeToolBarIcon(self.action)
            self.iface.removePluginMenu("&OSMFresh", self.action)
            self.action = None
        if self.dialog is not None:
            self.dialog.close()
            self.dialog = None

    def show_dialog(self):
        if self.dialog is None:
            self.dialog = OsmFreshDialog(self.iface)
        self.dialog.show()
        self.dialog.raise_()
        self.dialog.activateWindow()
