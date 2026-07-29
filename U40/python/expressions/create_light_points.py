from qgis.core import *
from qgis.PyQt.QtCore import QVariant
from math import radians, cos, sin, pi

@qgsfunction(args='auto', group='Custom')
def create_light_points(x, y, radius_m, count, az1, az2=None, az3=None, feature=None, parent=None):
    """
    Создаёт точки вокруг центра (x, y) в зависимости от количества и азимутов.
    НЕ использует pyproj - использует встроенные преобразования QGIS.
    """
    if count <= 0:
        return QgsGeometry()

    # Получаем текущий проект
    project = QgsProject.instance()
    
    # Создаём преобразователи координат
    crs_4326 = QgsCoordinateReferenceSystem("EPSG:4326")
    crs_3857 = QgsCoordinateReferenceSystem("EPSG:3857")
    
    # Преобразуем центр в 3857
    center_4326 = QgsPointXY(x, y)
    
    # Создаём преобразователь
    transform_to_3857 = QgsCoordinateTransform(crs_4326, crs_3857, project)
    center_3857 = transform_to_3857.transform(center_4326)
    
    points_3857 = []
    center_x_3857 = center_3857.x()
    center_y_3857 = center_3857.y()

    # Логика создания точек (без изменений)
    if count == 1:
        angle = radians(90 - az1)
        dx = radius_m * cos(angle)
        dy = radius_m * sin(angle)
        points_3857.append(QgsPointXY(center_x_3857 + dx, center_y_3857 + dy))

    elif count == 2:
        if az1 == az2:
            for i in range(2):
                angle = radians(90 - (360 * i / 2))
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append(QgsPointXY(center_x_3857 + dx, center_y_3857 + dy))
        else:
            for az in [az1, az2]:
                angle = radians(90 - az)
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append(QgsPointXY(center_x_3857 + dx, center_y_3857 + dy))

    elif count == 3:
        azimuths = [az1, az2, az3]
        if len(set([a for a in azimuths if a is not None])) < 3:
            for i in range(3):
                angle = radians(90 - (360 * i / 3))
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append(QgsPointXY(center_x_3857 + dx, center_y_3857 + dy))
        else:
            for az in azimuths:
                angle = radians(90 - az)
                dx = radius_m * cos(angle)
                dy = radius_m * sin(angle)
                points_3857.append(QgsPointXY(center_x_3857 + dx, center_y_3857 + dy))

    else:  # count > 3
        for i in range(count):
            angle = radians(90 - (360 * i / count))
            dx = radius_m * cos(angle)
            dy = radius_m * sin(angle)
            points_3857.append(QgsPointXY(center_x_3857 + dx, center_y_3857 + dy))

    # Обратно в 4326
    transform_to_4326 = QgsCoordinateTransform(crs_3857, crs_4326, project)
    points_4326 = [transform_to_4326.transform(pt) for pt in points_3857]

    if len(points_4326) == 1:
        return QgsGeometry.fromPointXY(points_4326[0])
    else:
        return QgsGeometry.fromMultiPointXY(points_4326)
