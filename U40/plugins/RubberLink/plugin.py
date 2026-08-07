# -*- coding: utf-8 -*-
"""Toolbar toggle for RubberLink (v0.1)."""

import os

from qgis.PyQt.QtGui import QIcon
from qgis.PyQt.QtWidgets import QAction

from .sync_engine import SyncEngine

_PLUGIN_DIR = os.path.dirname(__file__)
_ICON_OFF = os.path.join(_PLUGIN_DIR, "icons", "rubber.svg")
_ICON_ON = os.path.join(_PLUGIN_DIR, "icons", "rubber_on.svg")


class RubberLinkPlugin:
    def __init__(self, iface):
        self.iface = iface
        self.action = None
        self.engine = SyncEngine(iface)

    def initGui(self):
        self.action = QAction(
            QIcon(_ICON_OFF),
            "⚡ Rubber Link",
            self.iface.mainWindow(),
        )
        self.action.setCheckable(True)
        self.action.setToolTip(
            "Вкл/выкл синхронизацию: Опоры↔ВЛ и Опоры УО↔ВЛ УО"
        )
        self.action.toggled.connect(self.toggle)
        self.iface.addToolBarIcon(self.action)
        self.iface.addPluginToMenu("&RubberLink", self.action)

    def unload(self):
        if self.action is not None:
            self.iface.removeToolBarIcon(self.action)
            self.iface.removePluginMenu("&RubberLink", self.action)
            self.action = None
        self.engine.disable()

    def toggle(self, checked):
        if self.action is not None:
            self.action.setIcon(QIcon(_ICON_ON if checked else _ICON_OFF))
        if checked:
            self.engine.enable()
        else:
            self.engine.disable()
