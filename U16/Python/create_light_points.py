from qgis.core import *
from qgis.PyQt.QtCore import QVariant
from pyproj import Transformer
from math import radians, cos, sin
import math

@qgsfunction(args='auto', group='Custom')
def create_light_points(x, y, radius_m, count, az1, az2=None, az3=None, feature=None, parent=None):
    """
    Создаёт точки вокруг центра (x, y) в зависимости от количества и азимутов.
    
    Параметры:
    - x, y: координаты центра в EPSG:4326 (долгота, широта)
    - radius_m: радиус в метрах
    - count: общее количество точек (1–3+)
    - az1, az2, az3: азимуты в градусах (0 = север, 90 = восток и т.д.)
    
    Логика:
    - Если count == 1 ? точка по az1
    - Если count == 2 ? если az1 == az2 ? равномерно по кругу, иначе по az1 и az2
    - Если count == 3 ? если есть совпадающие азимуты ? равномерно, иначе по az1, az2, az3
    - Если count > 3 ? всегда равномерно по кругу
    """
    if count <= 0:
        return QgsGeometry()

    # Преобразователи
    transformer_4326_to_3857 = Transformer.from_crs("EPSG:4326", "EPSG:3857", always_xy=True)
    transformer_3857_to_4326 = Transformer.from_crs("EPSG:3857", "EPSG:4326", always_xy=True)

    # Центр в 3857
    center_x_3857, center_y_3857 = transformer_4326_to_3857.transform(x, y)

    points_3857 = []

    if count == 1:
        angle = radians(90 - az1)  # QGIS: 0° = север, 90° = восток ? стандартный азимут
        dx = radius_m * cos(angle)
        dy = radius_m * sin(angle)
        points_3857.append((center_x_3857 + dx, center_y_3857 + dy))

    elif count == 2:
        if az1 == az2:
            # Равномерно по кругу
            for i in range(2):
                angle = radians(90 - (360 * i / 2))
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append((center_x_3857 + dx, center_y_3857 + dy))
        else:
            for az in [az1, az2]:
                angle = radians(90 - az)
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append((center_x_3857 + dx, center_y_3857 + dy))

    elif count == 3:
        azimuths = [az1, az2, az3]
        # Проверка на дубликаты
        if len(set([a for a in azimuths if a is not None])) < 3:
            # Есть дубликаты ? равномерно
            for i in range(3):
                angle = radians(90 - (360 * i / 3))
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append((center_x_3857 + dx, center_y_3857 + dy))
        else:
            for az in azimuths:
                angle = radians(90 - az)
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append((center_x_3857 + dx, center_y_3857 + dy))

    else:  # count > 3
        for i in range(count):
            angle = radians(90 - (360 * i / count))
            dx = radius_m * cos(angle)
            dy = radius_m * sin(angle)
            points_3857.append((center_x_3857 + dx, center_y_3857 + dy))

    # Обратно в 4326
    points_4326 = [transformer_3857_to_4326.transform(px, py) for px, py in points_3857]
    point_list = [QgsPointXY(px, py) for px, py in points_4326]

    if len(point_list) == 1:
        return QgsGeometry.fromPointXY(point_list[0])
    else:
        return QgsGeometry.fromMultiPointXY(point_list)
