# -*- coding: utf-8 -*-
"""
Макрос проекта QGIS для автозагрузки RubberLink (+ OSMFresh) из U40/plugins/.

Актуальный текст макроса также в OSMFresh/project_macro.py и в U40/u40.qgs.
"""

from __future__ import annotations

OPEN_PROJECT_MACRO = r'''
import os
import sys

from qgis.core import QgsProject


def _load_local_plugin(iface, package_name, plugin_attr, import_path, class_name):
    existing = getattr(iface, plugin_attr, None)
    if existing is not None:
        existing.unload()
        setattr(iface, plugin_attr, None)

    for name in list(sys.modules):
        if name == package_name or name.startswith(package_name + "."):
            del sys.modules[name]

    module = __import__(import_path, fromlist=[class_name])
    cls = getattr(module, class_name)
    plugin = cls(iface)
    plugin.initGui()
    setattr(iface, plugin_attr, plugin)
    print(f"[{package_name}] loaded from U40/plugins/")


def openProject():
    project_dir = os.path.dirname(QgsProject.instance().fileName())
    plugins_dir = os.path.join(project_dir, "plugins")
    if plugins_dir not in sys.path:
        sys.path.insert(0, plugins_dir)

    from qgis.utils import iface

    try:
        _load_local_plugin(
            iface, "RubberLink", "_rubberlink_plugin",
            "RubberLink.plugin", "RubberLinkPlugin",
        )
    except Exception as exc:
        print(f"[RubberLink] load failed: {exc}")

    try:
        _load_local_plugin(
            iface, "OSMFresh", "_osmfresh_plugin",
            "OSMFresh.plugin", "OSMFreshPlugin",
        )
    except Exception as exc:
        print(f"[OSMFresh] load failed: {exc}")


def saveProject():
    pass


def closeProject():
    from qgis.utils import iface
    for attr in ("_rubberlink_plugin", "_osmfresh_plugin"):
        existing = getattr(iface, attr, None)
        if existing is not None:
            existing.unload()
            setattr(iface, attr, None)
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
