# -*- coding: utf-8 -*-
"""User settings — stub; later QgsSettings / dialog."""

from qgis.core import QgsSettings


class Settings:
    GROUP = "RubberLink"

    def __init__(self):
        self.support_layer_id = None
        self.line_layer_ids = []
        self.tolerance = 0.01  # map units; typically meters
        self.search_mode = "coordinates"  # later: "relation_table"
        self.debug = True
        self.load()

    def load(self):
        s = QgsSettings()
        s.beginGroup(self.GROUP)
        self.tolerance = float(s.value("tolerance", self.tolerance))
        self.search_mode = s.value("search_mode", self.search_mode)
        self.debug = s.value("debug", self.debug) in (True, "true", "1", 1)
        self.support_layer_id = s.value("support_layer_id", None)
        s.endGroup()

    def save(self):
        s = QgsSettings()
        s.beginGroup(self.GROUP)
        s.setValue("tolerance", self.tolerance)
        s.setValue("search_mode", self.search_mode)
        s.setValue("debug", self.debug)
        if self.support_layer_id:
            s.setValue("support_layer_id", self.support_layer_id)
        s.endGroup()
