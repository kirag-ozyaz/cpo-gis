# OSMFresh — плагин (v0.1)

Обновление локальных OSM-таблиц в PostGIS из Overpass.

См. документацию: [docs/OSMFresh/README.md](../../../docs/OSMFresh/README.md).

## Загрузка с проектом

Макрос в `U40/u40.qgs` поднимает **RubberLink** и **OSMFresh**.  
При открытии проекта включите макросы — на тулбаре появится **OSMFresh Update**.

## CLI

```powershell
$env:PYTHONPATH = "D:\Проект\GIS_N\U40\plugins"
python -m OSMFresh.cli
```
