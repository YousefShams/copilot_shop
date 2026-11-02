import 'dart:async';

import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_dark_mode_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_notifications_enabled_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_measurement_unit_params.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_notifications_enabled_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_measurement_unit_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_dark_mode_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/watch_notifications_enabled_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/watch_measurement_unit_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/watch_dark_mode_usecase.dart';
import 'package:ai_operator_app/modules/settings/presentation/viewmodel/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsViewModel extends Cubit<SettingsState> {
  SettingsViewModel({
    required WatchDarkModeUseCase watchDarkMode,
    required SetDarkModeUseCase setDarkMode,
    required WatchNotificationsEnabledUseCase watchNotificationsEnabled,
    required SetNotificationsEnabledUseCase setNotificationsEnabled,
    required WatchMeasurementUnitUseCase watchMeasurementUnit,
    required SetMeasurementUnitUseCase setMeasurementUnit,
  }) : _watchDarkMode = watchDarkMode,
       _setDarkMode = setDarkMode,
       _watchNotificationsEnabled = watchNotificationsEnabled,
       _setNotificationsEnabled = setNotificationsEnabled,
       _watchMeasurementUnit = watchMeasurementUnit,
       _setMeasurementUnit = setMeasurementUnit,
       super(SettingsInitial()) {
    _darkModeSubscription = _watchDarkMode.call().listen(_onDarkModeChanged);
    _notificationsSubscription = _watchNotificationsEnabled.call().listen(
      _onNotificationsChanged,
    );
    _measurementUnitSubscription = _watchMeasurementUnit.call().listen(
      _onMeasurementUnitChanged,
    );
  }

  final WatchDarkModeUseCase _watchDarkMode;
  final SetDarkModeUseCase _setDarkMode;
  final WatchNotificationsEnabledUseCase _watchNotificationsEnabled;
  final SetNotificationsEnabledUseCase _setNotificationsEnabled;
  final WatchMeasurementUnitUseCase _watchMeasurementUnit;
  final SetMeasurementUnitUseCase _setMeasurementUnit;
  StreamSubscription<bool>? _darkModeSubscription;
  StreamSubscription<bool>? _notificationsSubscription;
  StreamSubscription<MeasurementUnit>? _measurementUnitSubscription;

  void _emitLoaded({
    bool? isDarkModeEnabled,
    bool? areNotificationsEnabled,
    MeasurementUnit? measurementUnit,
  }) {
    if (isClosed) return;
    emit(
      SettingsLoaded(
        isDarkModeEnabled: isDarkModeEnabled ?? state.isDarkModeEnabled,
        areNotificationsEnabled:
            areNotificationsEnabled ?? state.areNotificationsEnabled,
        measurementUnit: measurementUnit ?? state.measurementUnit,
      ),
    );
  }

  void _onDarkModeChanged(bool enabled) {
    if (isClosed) {
      return;
    }
    _emitLoaded(isDarkModeEnabled: enabled);
  }

  void _onNotificationsChanged(bool enabled) {
    _emitLoaded(areNotificationsEnabled: enabled);
  }

  void _onMeasurementUnitChanged(MeasurementUnit unit) {
    _emitLoaded(measurementUnit: unit);
  }

  Future<void> setDarkMode(bool enabled) async {
    if (isClosed) return;
    _emitLoading();
    final result = await _setDarkMode.execute(
      SetDarkModeParams(enabled: enabled),
    );
    if (isClosed) return;
    result.fold(_emitError, (_) {});
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    if (isClosed) return;
    _emitLoading();
    final result = await _setNotificationsEnabled.execute(
      SetNotificationsEnabledParams(enabled: enabled),
    );
    if (isClosed) return;
    result.fold(_emitError, (_) {});
  }

  Future<void> setMeasurementUnit(MeasurementUnit unit) async {
    if (isClosed) return;
    _emitLoading();
    final result = await _setMeasurementUnit.execute(
      SetMeasurementUnitParams(unit: unit),
    );
    if (isClosed) return;
    result.fold(_emitError, (_) {});
  }

  void _emitLoading() {
    emit(
      SettingsLoading(
        isDarkModeEnabled: state.isDarkModeEnabled,
        areNotificationsEnabled: state.areNotificationsEnabled,
        measurementUnit: state.measurementUnit,
      ),
    );
  }

  void _emitError(Error error) {
    if (isClosed) return;
    emit(
      SettingsError(
        isDarkModeEnabled: state.isDarkModeEnabled,
        areNotificationsEnabled: state.areNotificationsEnabled,
        measurementUnit: state.measurementUnit,
        error: error,
      ),
    );
  }

  @override
  Future<void> close() async {
    await Future.wait([
      _darkModeSubscription?.cancel() ?? Future<void>.value(),
      _notificationsSubscription?.cancel() ?? Future<void>.value(),
      _measurementUnitSubscription?.cancel() ?? Future<void>.value(),
    ]);
    await super.close();
  }
}
