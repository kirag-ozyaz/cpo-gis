# -*- coding: utf-8 -*-
"""OSMFresh update dialog."""

from __future__ import annotations

from pathlib import Path

from qgis.core import QgsApplication, QgsProject
from qgis.PyQt.QtWidgets import (
    QCheckBox,
    QComboBox,
    QDialog,
    QDialogButtonBox,
    QFormLayout,
    QGroupBox,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QMessageBox,
    QPlainTextEdit,
    QPushButton,
    QSpinBox,
    QVBoxLayout,
)

from .overpass import OVERPASS_SERVERS, format_overpass_advice
from .settings import Settings
from .task import OsmFreshUpdateTask


class OsmFreshDialog(QDialog):
    def __init__(self, iface, parent=None):
        super().__init__(parent or iface.mainWindow())
        self.iface = iface
        self.settings = Settings()
        self._task: OsmFreshUpdateTask | None = None

        self.setWindowTitle("OSMFresh — обновление из Overpass")
        self.resize(680, 600)

        root = QVBoxLayout(self)

        steps = QGroupBox("Что обновлять")
        steps_l = QVBoxLayout(steps)
        self.cb_bbox = QCheckBox("Адреса по bbox КЛ → MapObjectOSM")
        self.cb_area = QCheckBox("Адреса по области → MapObjectOSM_UlyanovskOblast")
        self.cb_power = QCheckBox("Энергообъекты → PowerObjectsOSM")
        self.cb_streets = QCheckBox("Улицы (highway+name) → StreetsOSM")
        self.cb_bbox.setChecked(self.settings.update_bbox)
        self.cb_area.setChecked(self.settings.update_area)
        self.cb_power.setChecked(self.settings.update_power)
        self.cb_streets.setChecked(self.settings.update_streets)
        steps_l.addWidget(self.cb_bbox)
        steps_l.addWidget(self.cb_area)
        steps_l.addWidget(self.cb_power)
        steps_l.addWidget(self.cb_streets)
        root.addWidget(steps)

        db_box = QGroupBox("PostgreSQL / PostGIS")
        form = QFormLayout(db_box)
        self.ed_host = QLineEdit(self.settings.host)
        self.ed_port = QLineEdit(str(self.settings.port))
        self.ed_dbname = QLineEdit(self.settings.dbname)
        self.ed_user = QLineEdit(self.settings.user)
        self.ed_password = QLineEdit(self.settings.password)
        self.ed_password.setEchoMode(QLineEdit.Password)
        self.ed_schema = QLineEdit(self.settings.schema)
        form.addRow("Host", self.ed_host)
        form.addRow("Port", self.ed_port)
        form.addRow("Database", self.ed_dbname)
        form.addRow("User", self.ed_user)
        form.addRow("Password", self.ed_password)
        form.addRow("Schema", self.ed_schema)
        root.addWidget(db_box)

        osm_box = QGroupBox("Overpass")
        osm_form = QFormLayout(osm_box)
        self.ed_area = QLineEdit(self.settings.area_name)

        self.cb_server = QComboBox()
        self.cb_server.setMinimumWidth(360)
        for label, url in OVERPASS_SERVERS:
            self.cb_server.addItem(label, url)
        # выбрать сохранённый сервер
        saved_url = self.settings.overpass_url
        idx = self.cb_server.findData(saved_url)
        if idx >= 0:
            self.cb_server.setCurrentIndex(idx)
        else:
            # неизвестный URL — добавить как «свой»
            self.cb_server.addItem(f"Свой: {saved_url}", saved_url)
            self.cb_server.setCurrentIndex(self.cb_server.count() - 1)

        self.ed_custom_url = QLineEdit()
        self.ed_custom_url.setPlaceholderText("Или введите свой URL interpreter…")
        self.ed_custom_url.setClearButtonEnabled(True)

        self.sp_timeout = QSpinBox()
        self.sp_timeout.setRange(60, 1800)
        self.sp_timeout.setValue(int(self.settings.overpass_timeout_s))
        self.cb_mirrors = QCheckBox("При ошибке пробовать другие серверы из списка")
        self.cb_mirrors.setChecked(self.settings.use_overpass_mirrors)
        self.cb_buildings = QCheckBox("Включать здания без адреса (building=*) — тяжелее")
        self.cb_buildings.setChecked(self.settings.include_buildings)
        osm_form.addRow("Область", self.ed_area)
        osm_form.addRow("Сервер", self.cb_server)
        osm_form.addRow("Свой URL", self.ed_custom_url)
        osm_form.addRow("Timeout, с", self.sp_timeout)
        osm_form.addRow("", self.cb_mirrors)
        osm_form.addRow("", self.cb_buildings)
        root.addWidget(osm_box)

        resume_box = QGroupBox("Дозагрузка после сбоев")
        resume_form = QFormLayout(resume_box)
        self.cb_resume = QCheckBox("Продолжать с места сбоя (чекпоинт)")
        self.cb_resume.setChecked(self.settings.resume_enabled)
        self.sp_ttl = QSpinBox()
        self.sp_ttl.setRange(1, 168)
        self.sp_ttl.setSuffix(" ч")
        self.sp_ttl.setValue(int(self.settings.resume_ttl_hours))
        self.sp_ttl.setToolTip("Если за это время обновление не завершилось — при следующем запуске начнём заново")
        self.lbl_checkpoint = QLabel()
        self.lbl_checkpoint.setWordWrap(True)
        self.btn_clear_cp = QPushButton("Сбросить чекпоинт")
        self.btn_clear_cp.clicked.connect(self.clear_checkpoint)
        resume_form.addRow("", self.cb_resume)
        resume_form.addRow("Срок дозагрузки", self.sp_ttl)
        resume_form.addRow(self.lbl_checkpoint)
        resume_form.addRow("", self.btn_clear_cp)
        root.addWidget(resume_box)
        self._refresh_checkpoint_label()

        hint = QLabel(
            "Запросы к Overpass идут по частям; после каждой части пишется чекпоинт. "
            "Готовые таблицы при дозагрузке пропускаются. "
            "Таблицы пересоздаются (DROP + CREATE). Sity.* и NetworkElectric.* не изменяются."
        )
        hint.setWordWrap(True)
        root.addWidget(hint)

        self.log = QPlainTextEdit()
        self.log.setReadOnly(True)
        self.log.setPlaceholderText("Лог обновления…")
        root.addWidget(self.log, stretch=1)

        buttons = QHBoxLayout()
        self.btn_run = QPushButton("Запустить")
        self.btn_run.clicked.connect(self.start_update)
        self.btn_cancel_task = QPushButton("Отменить задачу")
        self.btn_cancel_task.setEnabled(False)
        self.btn_cancel_task.clicked.connect(self.cancel_task)
        close_box = QDialogButtonBox(QDialogButtonBox.Close)
        close_box.rejected.connect(self.reject)
        buttons.addWidget(self.btn_run)
        buttons.addWidget(self.btn_cancel_task)
        buttons.addStretch(1)
        buttons.addWidget(close_box)
        root.addLayout(buttons)

    def append_log(self, text: str) -> None:
        self.log.appendPlainText(text)

    def _collect_settings(self) -> Settings:
        s = self.settings
        s.host = self.ed_host.text().strip()
        s.port = self.ed_port.text().strip()
        s.dbname = self.ed_dbname.text().strip()
        s.user = self.ed_user.text().strip()
        s.password = self.ed_password.text()
        s.schema = self.ed_schema.text().strip() or "OSMFresh"
        s.area_name = self.ed_area.text().strip()
        custom = self.ed_custom_url.text().strip()
        if custom:
            s.overpass_url = custom
        else:
            data = self.cb_server.currentData()
            s.overpass_url = str(data) if data else self.cb_server.currentText().strip()
        s.overpass_timeout_s = int(self.sp_timeout.value())
        s.use_overpass_mirrors = self.cb_mirrors.isChecked()
        s.include_buildings = self.cb_buildings.isChecked()
        s.update_bbox = self.cb_bbox.isChecked()
        s.update_area = self.cb_area.isChecked()
        s.update_power = self.cb_power.isChecked()
        s.update_streets = self.cb_streets.isChecked()
        s.resume_enabled = self.cb_resume.isChecked()
        s.resume_ttl_hours = float(self.sp_ttl.value())
        s.save()
        return s

    def _reports_dir(self) -> Path:
        project_path = QgsProject.instance().fileName()
        if project_path:
            # U40/u40.qgs → repo docs/OSMFresh
            u40 = Path(project_path).resolve().parent
            repo = u40.parent
            return repo / "docs" / "OSMFresh"
        return Path.cwd() / "docs" / "OSMFresh"

    def _refresh_checkpoint_label(self) -> None:
        from .checkpoint import CheckpointStore

        store = CheckpointStore(
            self._reports_dir(),
            ttl_hours=float(self.sp_ttl.value()),
        )
        self.lbl_checkpoint.setText(store.status_text())

    def clear_checkpoint(self) -> None:
        from .checkpoint import CheckpointStore

        store = CheckpointStore(self._reports_dir(), ttl_hours=float(self.sp_ttl.value()))
        store.clear()
        self._refresh_checkpoint_label()
        QMessageBox.information(self, "OSMFresh", "Чекпоинт сброшен.")

    def start_update(self) -> None:
        if self._task is not None:
            return
        s = self._collect_settings()
        if not any([s.update_bbox, s.update_area, s.update_power, s.update_streets]):
            QMessageBox.warning(self, "OSMFresh", "Выберите хотя бы одну таблицу.")
            return
        try:
            from .db import _ensure_driver

            _ensure_driver()
        except ImportError as exc:
            QMessageBox.critical(self, "OSMFresh", str(exc))
            return

        options = {
            "connection": s.connection_params(),
            "schema": s.schema,
            "area_name": s.area_name,
            "bbox_table": s.bbox_table,
            "area_table": s.area_table,
            "power_table": s.power_table,
            "streets_table": s.streets_table,
            "update_bbox": s.update_bbox,
            "update_area": s.update_area,
            "update_power": s.update_power,
            "update_streets": s.update_streets,
            "overpass_url": s.overpass_url,
            "overpass_timeout_s": s.overpass_timeout_s,
            "use_mirrors": s.use_overpass_mirrors,
            "include_buildings": s.include_buildings,
            "bbox_buffer_deg": s.bbox_buffer_deg,
            "reports_dir": self._reports_dir(),
            "resume": s.resume_enabled,
            "resume_ttl_hours": s.resume_ttl_hours,
            "clear_checkpoint": False,
        }

        self.log.clear()
        self.append_log("Старт обновления OSMFresh…")
        self.btn_run.setEnabled(False)
        self.btn_cancel_task.setEnabled(True)

        task = OsmFreshUpdateTask(options)
        task.log_message.connect(self.append_log)
        task.taskCompleted.connect(lambda: self._on_finished(True))
        task.taskTerminated.connect(lambda: self._on_finished(False))
        self._task = task
        QgsApplication.taskManager().addTask(task)

    def cancel_task(self) -> None:
        if self._task is not None:
            self._task.cancel()
            self.append_log("Запрошена отмена…")

    def _on_finished(self, ok: bool) -> None:
        task = self._task
        self._task = None
        self.btn_run.setEnabled(True)
        self.btn_cancel_task.setEnabled(False)
        self._refresh_checkpoint_label()

        if task is None:
            return
        if ok and task.result is not None:
            self._reload_osm_layers()
            QMessageBox.information(
                self,
                "OSMFresh",
                f"Обновление завершено за {task.result['elapsed_s']:.1f} с.\n"
                f"Отчёт: {task.result['summary']}",
            )
        else:
            err = task.error or "Задача прервана или завершилась с ошибкой. См. лог."
            QMessageBox.critical(
                self,
                "OSMFresh",
                err
                + format_overpass_advice(err)
                + "\n\nПрогресс сохранён в чекпоинте — можно запустить снова для дозагрузки "
                f"(срок {int(self.sp_ttl.value())} ч).",
            )

    def _reload_osm_layers(self) -> None:
        schema = self.ed_schema.text().strip().lower()
        markers = (
            "mapobjectosm",
            "powerobjectsosm",
            "streetsosm",
            schema,
            "osmfresh",
        )
        for layer in QgsProject.instance().mapLayers().values():
            src = (layer.source() or "").lower()
            if any(m in src for m in markers):
                layer.dataProvider().reloadData()
                layer.triggerRepaint()
                self.append_log(f"Перезагружен слой: {layer.name()}")
