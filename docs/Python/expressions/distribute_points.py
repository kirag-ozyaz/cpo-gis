from qgis.core import *
from qgis.PyQt.QtCore import QVariant
from pyproj import Transformer
from math import radians, cos, sin
import math
from qgis.core import QgsPointXY, QgsGeometry


@qgsfunction(args='auto', group='Custom')
def distribute_points(center_geom, distance, count_points):
#Распределяет точки вокруг центральной геометрии на сфере.
#
#   :param center_geom: Центральная геометрия (QgsGeometry).
#    :param distance: Расстояние в метрах.
#    :param count_points: Количество точек.
#    :return: Список геометрий точек.

    points = []
    center_x, center_y = center_geom.asPoint().x(), center_geom.asPoint().y()

    for i in range(count_points):
        angle = 2 * math.pi * i / count_points  # Угол для текущей точки
        azimuth = math.degrees(angle)  # Азимут в градусах

        # Рассчитываем новую точку на сфере
        new_point = QgsGeometry(center_geom).project(distance, azimuth)
        points.append(new_point)

    return points
"""
# Пример использования
center_geom = QgsGeometry.fromPointXY(QgsPointXY(30.0, 60.0))  # Центральная точка
distance = 100  # Расстояние в метрах
count_points = 8  # Количество точек
points = distribute_points(center_geom, distance, count_points)

# Добавляем точки в слой
layer = QgsVectorLayer("Point?crs=EPSG:3857", "Distributed Points", "memory")
provider = layer.dataProvider()
for point_geom in points:
    feature = QgsFeature()
    feature.setGeometry(point_geom)
    provider.addFeature(feature)

QgsProject.instance().addMapLayer(layer)
"""
