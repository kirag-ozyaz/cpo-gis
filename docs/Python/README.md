# Python-скрипты CPO GIS

Копии рабочих скриптов проекта (источники: `U40/python/expressions`, `U40/_python`, `U40/QML`).  
Оригиналы в `U16`/`U40` **не удаляем** — эта папка для документации и удобной установки.

| Папка | Тип | Куда ставить |
|-------|-----|--------------|
| [`expressions/`](expressions/) | функции выражений QGIS (`@qgsfunction`) | профиль QGIS → `python/expressions` |
| [`tools/`](tools/) | утилита командной строки (GDAL/OGR) | любой каталог, запуск из терминала |

Плагины **RubberLink** и **OSMFresh** здесь не дублируются — см. [../../U40/plugins/RubberLink/](../../U40/plugins/RubberLink/) и [../../U40/plugins/OSMFresh/](../../U40/plugins/OSMFresh/).

---

## Установка expression-функций

1. Скопировать нужные `.py` из `docs/Python/expressions/` в профиль QGIS:

```
%AppData%\QGIS\QGIS3\profiles\default\python\expressions\
```

(если профиль не `default` — подставьте своё имя профиля)

2. Перезапустить QGIS **или** в калькуляторе выражений обновить список функций.
3. Проверить группу **Custom**: должны появиться имена функций из файлов.

Исходное соглашение проекта: `U40/_python/info.txt`, `U16/Python/info.txt`.

Зависимости:
- `create_circle.py`, `distribute_points.py` — пакет **pyproj** (обычно есть в QGIS OSGeo4W).
- `create_light_points.py`, `offset_point_by_display_distance.py` — только API QGIS.

---

## Скрипты выражений

### `create_circle.py` → `create_circle(...)`

Строит окружность (MultiPoint) или одну точку по азимуту вокруг центра.

| Аргумент | Смысл |
|----------|--------|
| `center_x`, `center_y` | центр в **EPSG:4326** (долгота, широта) |
| `radius` | радиус, **метры** (через EPSG:3857) |
| `count_points` | число точек на окружности |
| `azimuth` | азимут в градусах; если **≥ 0** — одна точка на этом направлении; если **-1** — полный набор точек |

Возврат: геометрия Point или MultiPoint (WGS84).

### `create_light_points.py` → `create_light_points(...)`

Точки «по свету» / вокруг опоры: центр + радиус + число точек и азимуты. Без pyproj — через `QgsCoordinateTransform`.

| Аргумент | Смысл |
|----------|--------|
| `x`, `y` | центр EPSG:4326 |
| `radius_m` | радиус, метры |
| `count` | 1 / 2 / 3 / больше |
| `az1`, `az2`, `az3` | азимуты; при совпадении или нехватке — равномерное распределение по кругу |

### `distribute_points.py` → `distribute_points(...)`

Равномерно раскладывает точки вокруг центральной геометрии на заданном расстоянии (`project` по азимуту).

| Аргумент | Смысл |
|----------|--------|
| `center_geom` | центральная геометрия (точка) |
| `distance` | расстояние, метры |
| `count_points` | количество точек |

Возврат: список геометрий (как в исходнике; для использования в выражениях может потребоваться доработка под конкретный слой).

### `offset_point_by_display_distance.py` → `offset_point_by_display_distance(...)`

Смещение точки по экранным координатам из атрибута (например `DISP_OFF`), с учётом масштаба карты. Нужен открытый canvas (`iface`).

Типичное выражение в стиле (из `U40/QML/info.txt`):

```
make_line($geometry, offset_point_by_display_distance("DISP_OFF", 1000))
```

---

## Утилиты (`tools/`)

### `displacement.py`

CLI на **OGR**: раздвигает совпадающие точки shapefile по окружности, чтобы все были видны.

**Требования:** Python 2/совместимый GDAL (`osgeo.ogr`) или окружение OSGeo4W с OGR.

```text
python displacement.py [OPTIONS] INPUT.shp OUTPUT.shp
```

| Опция | Описание |
|-------|----------|
| `-d` / `--distance` | радиус смещения (по умолчанию `0.00015` в единицах CRS) |
| `-r` / `--rotate` | для двух точек — выстроить горизонтально |
| `-l` / `--log` | файл лога совпадений |
| `-f` / `--field` | поле атрибута для лога (вместе с `-l`) |

Пример:

```text
python displacement.py -d 0.0002 -r input_points.shp output_points.shp
```

В проекте лежит также в `U40/QML/displacement.py` и `U16/QML/displacement.py`.

---

## Связанные файлы вне этой папки

| Путь | Назначение |
|------|------------|
| `U40/python/expressions/`, `U40/_python/` | те же expression-скрипты у рабочего проекта U40 |
| `U16/Python/` | копии для стека 3.16 |
| `U40/_python/Меняем модули/` | патчи файлов плагина **Lizmap** (`plugin.py`, `server_lwc.py`, …) — не expression; подмена внутри установленного плагина |
| [`U40/plugins/RubberLink/`](../../U40/plugins/RubberLink/) | плагин синхронизации опор ↔ ВЛ |

Сюда патчи Lizmap **не копировались** (большие чужие модули); при необходимости берите из `U40/_python/Меняем модули/`.
