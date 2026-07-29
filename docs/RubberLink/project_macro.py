# -*- coding: utf-8 -*-
"""
Пример макроса проекта QGIS для автозагрузки временного RubberLink из docs/.

Проект → Свойства → Макросы → включить макросы → вставить openProject().

Путь ниже рассчитан на структуру:
  GIS/
    docs/RubberLink/   ← этот пакет
    U40/u40.qgs
"""

from __future__ import annotations

# --- фрагмент для вставки в макрос проекта --------------------------

OPEN_PROJECT_MACRO = r'''
import os
import sys

from qgis.core import QgsProject


def openProject():
    project_dir = os.path.dirname(QgsProject.instance().fileName())
    # U40 -> GIS root -> docs
    gis_root = os.path.dirname(project_dir)
    docs_dir = os.path.join(gis_root, "docs")
    if docs_dir not in sys.path:
        sys.path.insert(0, docs_dir)

    try:
        import RubberLink as rubber_pkg
        from RubberLink.plugin import RubberLinkPlugin
        from qgis.utils import iface

        # избегаем двойной регистрации при повторном открытии
        existing = getattr(iface, "_rubberlink_plugin", None)
        if existing is not None:
            existing.unload()

        plugin = RubberLinkPlugin(iface)
        plugin.initGui()
        iface._rubberlink_plugin = plugin
        print("[RubberLink] loaded from docs (temporary)")
    except Exception as exc:
        print(f"[RubberLink] load failed: {exc}")


def saveProject():
    pass


def closeProject():
    from qgis.utils import iface
    existing = getattr(iface, "_rubberlink_plugin", None)
    if existing is not None:
        existing.unload()
        iface._rubberlink_plugin = None
'''


def start(iface=None):
    """Программный старт (если вызывают из своего loader)."""
    if iface is None:
        from qgis.utils import iface as _iface

        iface = _iface
    from .plugin import RubberLinkPlugin

    plugin = RubberLinkPlugin(iface)
    plugin.initGui()
    return plugin
