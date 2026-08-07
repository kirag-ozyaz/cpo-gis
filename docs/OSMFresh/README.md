# OSMFresh — плагин обновления OSM из Overpass

Пересоздание таблиц схемы `OSMFresh` в PostGIS из Overpass API.  
Логика перенесена из `SKS/cable_terminus` (скрипты `update_osm_*_from_overpass.py`).

Расположение: [`U40/plugins/OSMFresh/`](../../U40/plugins/OSMFresh/).

## Таблицы

| Таблица | Содержимое |
|--------|------------|
| `OSMFresh.MapObjectOSM` | Адреса/здания в bbox вокруг КЛ (`NetworkElectric.LineCable*`) |
| `OSMFresh.MapObjectOSM_UlyanovskOblast` | Адреса/здания по области |
| `OSMFresh.PowerObjectsOSM` | ТП, ПС, РП и др. энергообъекты |
| `OSMFresh.StreetsOSM` | Именованные улицы (`highway` + `name`), линии |

Геометрия адресов/power: `MultiPolygon`; улицы: `MultiLineString`, SRID 4326. Таблицы `Sity.*` и `NetworkElectric.*` **не** изменяются.

## QGIS UI

1. Откройте `U40/u40.qgs` с включёнными макросами.
2. На тулбаре — кнопка **OSMFresh Update**.
3. Отметьте таблицы, проверьте подключение к БД (по умолчанию `192.168.1.33` / `U10`), нажмите **Запустить**.

Обновление идёт в фоне (`QgsTask`). После успеха слои OSMFresh в проекте перезагружаются.

## Дозагрузка после сбоев

Прогресс пишется в `docs/OSMFresh/checkpoint/`:
- после каждой части Overpass-запроса;
- после успешной записи таблицы в PostGIS.

При повторном запуске готовые таблицы пропускаются, незавершённые части докачиваются.

В диалоге:
- **Продолжать с места сбоя** — вкл/выкл дозагрузки;
- **Срок дозагрузки, ч** (по умолчанию 24) — если за это время не закончили, следующий запуск начинается заново;
- **Сбросить чекпоинт** — принудительный старт с нуля.

Срок и флаги сохраняются в QgsSettings.

## Overpass

Запросы идут **последовательно**: адреса — `housenumber` → `street` → `place` → опционально `building`; энергообъекты и улицы — по группам тегов.

Список серверов в UI (`lz4`, `z`, `overpass-api.de`, `kumi`, `private.coffee`).

## CLI

```powershell
cd D:\Проект\GIS_N
$env:PYTHONPATH = "U40\plugins"
python -m OSMFresh.cli
```

Пропуск / дозагрузка:

```powershell
$env:OSM_SKIP_BBOX = "1"
$env:OSM_RESUME = "1"
$env:OSM_RESUME_TTL_HOURS = "24"
$env:OSM_CLEAR_CHECKPOINT = "0"
python -m OSMFresh.cli
```

Отчёты: `docs/OSMFresh/`.

## Зависимости

Нужен **psycopg** (v3) или **psycopg2**:

```bash
pip install "psycopg[binary]>=3.3"
```
