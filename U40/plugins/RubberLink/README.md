# RubberLink — плагин (v0.1)

Синхронизация **опор ↔ вершин линий** в QGIS Desktop + PostGIS.

Расположение: `U40/plugins/RubberLink/`. См. [docs/05-размещение.md](../../../docs/05-размещение.md).

## Сети

| Сеть | Опоры | Линии |
|------|--------|--------|
| Электросеть | `Опоры` (`PillarsAirCable`) | `Воздушные линии` (`AirCable`) |
| Уличное освещение | `Опоры УО` (`PillarsAirCableUON`) | `Воздушные линии УО` (`AirCableUO`) |

Слои ищутся по имени в проекте, иначе — по имени таблицы в `layer.source()`.

## Структура

```
U40/plugins/RubberLink/
  README.md
  metadata.txt           ← описание для Plugin Manager
  icon.png / icon.svg
  icons/                 ← иконки тулбара
  __init__.py            ← classFactory (классический плагин)
  plugin.py              ← GUI: кнопка тулбара
  sync_engine.py         ← вкл/выкл + geometryChanged
  sync_lock.py           ← защита от рекурсии
  geometry_engine.py     ← заглушка (v0.3+)
  search_engine.py       ← заглушка (v0.2+)
  settings.py            ← заглушка настроек
  project_macro.py       ← автозагрузка из макроса .qgs
```

## Что делает v0.1

- Кнопка **Rubber Link** (checkable) на панели.
- При включении подписывается на `geometryChanged` точечных и линейных слоёв.
- В консоль Python пишет `RubberLink enabled` / `Geometry changed …`.
- Синхронизации геометрии ещё нет (это v0.3 / v0.4).

## Загрузка с проектом (рекомендуется)

Макрос уже прописан в `U40/u40.qgs`. При открытии проекта:

1. В QGIS включите макросы (если спросит — **Enable Macros**).
2. На тулбаре появится кнопка RubberLink.
3. В режиме редактирования включите кнопку и двигайте точку/линию — смотрите **Python Console**.

Минимум QGIS: **3.40** (целевой стек U40).

## Альтернатива: классический плагин профиля

1. Скопировать папку `RubberLink` в:

   `%AppData%\QGIS\QGIS3\profiles\default\python\plugins\RubberLink\`

2. **Плагины → Управление и установка плагинов → Установленные** — включить **RubberLink**.

## Следующие шаги

| Версия | Содержание |
|--------|------------|
| 0.2 | настройки слоёв + `QgsSpatialIndex` в `search_engine.py` |
| 0.3 | опора → вершины линий |
| 0.4 | линия → опора |
| 1.0 | Undo, лог, доработка стабильности |
