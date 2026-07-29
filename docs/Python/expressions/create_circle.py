from qgis.core import *
from qgis.PyQt.QtCore import QVariant
from pyproj import Transformer
from math import radians, cos, sin

@qgsfunction(args='auto', group='Custom')
def create_circle(center_x, center_y, radius, count_points, azimuth, feature, parent):
#
#    ������� ���������� � EPSG:4326, �������� �������������� �� EPSG:3857.
#    
#    ���������:
#    - center_x: ������� ������ ���������� (� ��������).
#    - center_y: ������ ������ ���������� (� ��������).
#    - radius: ������ ���������� (� ������).
#    - count_points: ���������� ����� �� ����������.
#    - azimuth: ���� (� ��������) ��� �������� ����� �����. ���� -1, ��������� ����������.
#    
#    ����������: ������ ����� � ������� WKT (Well-Known Text).
#    
     # �������� ������������ ��� �������������� ���������
    transformer_4326_to_3857 = Transformer.from_crs("EPSG:4326", "EPSG:3857", always_xy=True)
    transformer_3857_to_4326 = Transformer.from_crs("EPSG:3857", "EPSG:4326", always_xy=True)

    # �������������� ������ � EPSG:3857
    center_3857 = transformer_4326_to_3857.transform(center_x, center_y)

    if azimuth >= 0:
        # �������� ����� ����� ��� �������� �����
        angle = radians(90 - azimuth)
        dx = radius * cos(angle)  # �������������� ��������
        dy = radius * sin(angle)  # ������������ ��������
        new_x = center_3857[0] + dx
        new_y = center_3857[1] + dy
        point_4326 = transformer_3857_to_4326.transform(new_x, new_y)
        return QgsGeometry.fromPointXY(QgsPointXY(point_4326[0], point_4326[1]))
    else:
        # �������� ����� ���������� � EPSG:3857
        points_3857 = []
        for i in range(count_points):
            angle = radians(90 - 360 * i / count_points)
            dx = radius * cos(angle)  # �������������� ��������
            dy = radius * sin(angle)  # ������������ ��������
            new_x = center_3857[0] + dx
            new_y = center_3857[1] + dy
            points_3857.append((new_x, new_y))

        # �������������� ����� ������� � EPSG:4326
        points_4326 = [transformer_3857_to_4326.transform(x, y) for x, y in points_3857]

        # �������� ��������� MultiPoint
        multi_point = QgsGeometry.fromMultiPointXY([QgsPointXY(x, y) for x, y in points_4326])
        return multi_point
