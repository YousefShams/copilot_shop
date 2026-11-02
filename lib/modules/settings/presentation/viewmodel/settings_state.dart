import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';

sealed class SettingsState {
  final bool isDarkModeEnabled;
  final bool areNotificationsEnabled;
  final MeasurementUnit measurementUnit;

  SettingsState({
    required this.isDarkModeEnabled,
    required this.areNotificationsEnabled,
    required this.measurementUnit,
  });
}

class SettingsInitial extends SettingsState {
  SettingsInitial({
    super.isDarkModeEnabled = false,
    super.areNotificationsEnabled = false,
    super.measurementUnit = MeasurementUnit.metric,
  });
}

class SettingsLoading extends SettingsState {
  SettingsLoading({
    required super.isDarkModeEnabled,
    required super.areNotificationsEnabled,
    required super.measurementUnit,
  });
}

class SettingsLoaded extends SettingsState {
  SettingsLoaded({
    required super.isDarkModeEnabled,
    required super.areNotificationsEnabled,
    required super.measurementUnit,
  });
}

class SettingsError extends SettingsState {
  final Error error;

  SettingsError({
    required super.isDarkModeEnabled,
    required super.areNotificationsEnabled,
    required super.measurementUnit,
    required this.error,
  });
}
