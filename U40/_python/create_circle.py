from qgis.core import *
from qgis.PyQt.QtCore import QVariant
from pyproj import Transformer
from math import radians, cos, sin

@qgsfunction(args='auto', group='Custom')
def create_circle(center_x, center_y, radius, count_points, azimuth, feature, parent):
#
#    Создает окружность в EPSG:4326, выполняя преобразование из EPSG:3857.
#    
#    Параметры:
#    - center_x: Долгота центра окружности (в градусах).
#    - center_y: Широта центра окружности (в градусах).
#    - radius: Радиус окружности (в метрах).
#    - count_points: Количество точек на окружности.
#    - azimuth: Угол (в градусах) для создания одной точки. Если -1, создается окружность.
#    
#    Возвращает: Список точек в формате WKT (Well-Known Text).
#    
     # Создание трансформера для преобразования координат
    transformer_4326_to_3857 = Transformer.from_crs("EPSG:4326", "EPSG:3857", always_xy=True)
    transformer_3857_to_4326 = Transformer.from_crs("EPSG:3857", "EPSG:4326", always_xy=True)

    # Преобразование центра в EPSG:3857
    center_3857 = transformer_4326_to_3857.transform(center_x, center_y)

    if azimuth >= 0:
        # Создание одной точки под заданным углом
        angle = radians(90 - azimuth)
        dx = radius * cos(angle)  # Горизонтальное смещение
        dy = radius * sin(angle)  # Вертикальное смещение
        new_x = center_3857[0] + dx
        new_y = center_3857[1] + dy
        point_4326 = transformer_3857_to_4326.transform(new_x, new_y)
        return QgsGeometry.fromPointXY(QgsPointXY(point_4326[0], point_4326[1]))
    else:
        # Создание точек окружности в EPSG:3857
        points_3857 = []
        for i in range(count_points):
            angle = radians(90 - 360 * i / count_points)
            dx = radius * cos(angle)  # Горизонтальное смещение
            dy = radius * sin(angle)  # Вертикальное смещение
            new_x = center_3857[0] + dx
            new_y = center_3857[1] + dy
            points_3857.append((new_x, new_y))

        # Преобразование точек обратно в EPSG:4326
        points_4326 = [transformer_3857_to_4326.transform(x, y) for x, y in points_3857]

        # Создание геометрии MultiPoint
        multi_point = QgsGeometry.fromMultiPointXY([QgsPointXY(x, y) for x, y in points_4326])
        return multi_point
