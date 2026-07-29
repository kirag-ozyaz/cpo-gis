from qgis.core import *
from qgis.gui import *
from qgis.utils import iface


@qgsfunction(args='auto', group='Custom')
def offset_point_by_display_distance(displayOffsetStr, conversionFactor, feature, parent):
    """
    Смещает точку по экранному смещению из атрибута (DISP_OFF и т.п.),
    с учётом текущего масштаба карты.

    Используется в символике/выражениях линий к подписи, например:
    make_line($geometry, offset_point_by_display_distance("DISP_OFF", 1000))
    """
    scale = iface.mapCanvas().scale()
    locationPoint = (QgsPoint)(feature.geometry().asPoint())
    if displayOffsetStr != NULL:
        offsetParts = displayOffsetStr.split(",")
        offsetX = float(offsetParts[0])
        offsetY = float(offsetParts[1])
        labelPoint = locationPoint.project(offsetX / conversionFactor * scale, 90)
        labelPoint = labelPoint.project(offsetY / conversionFactor * scale, 180)
        return (QgsGeometry)(labelPoint)
    else:
        return (QgsGeometry)(locationPoint)
