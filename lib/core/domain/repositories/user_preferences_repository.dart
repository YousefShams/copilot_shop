import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';

/// Persistence for profile and app settings preferences.
abstract interface class UserPreferencesRepository {
  String? get profileName;

  /// Emits the current name, then each value saved through [saveProfileName].
  Stream<String?> watchProfileName();

  Future<void> saveProfileName(String name);

  String? get profileEmail;

  Stream<String?> watchProfileEmail();

  Future<void> saveProfileEmail(String? email);

  DateTime? get profileDateOfBirth;

  Stream<DateTime?> watchProfileDateOfBirth();

  Future<void> saveProfileDateOfBirth(DateTime? dateOfBirth);

  bool get isDarkModeEnabled;

  /// Emits the current value, then each value saved through [saveDarkModeEnabled].
  Stream<bool> watchDarkModeEnabled();

  Future<void> saveDarkModeEnabled(bool enabled);

  bool get notificationsEnabled;

  Stream<bool> watchNotificationsEnabled();

  Future<void> saveNotificationsEnabled(bool enabled);

  MeasurementUnit get measurementUnit;

  Stream<MeasurementUnit> watchMeasurementUnit();

  Future<void> saveMeasurementUnit(MeasurementUnit unit);
}
