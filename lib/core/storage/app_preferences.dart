import 'package:shared_preferences/shared_preferences.dart';
import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';

/// Local key-value storage backed by [SharedPreferences].
class AppPreferences {
  static late final SharedPreferences _preferences;

  static AppPreferences? instance;

  AppPreferences._();

  factory AppPreferences() {
    return instance ?? AppPreferences._();
  }

  static Future<void> initialize() async {
    _preferences = await SharedPreferences.getInstance();
  }

  String? get name => _preferences.getString(AppPreferencesKeys.name);

  Future<bool> setName(String value) {
    return _preferences.setString(AppPreferencesKeys.name, value);
  }

  Future<bool> clearName() {
    return _preferences.remove(AppPreferencesKeys.name);
  }

  String? get email => _preferences.getString(AppPreferencesKeys.email);

  Future<bool> setEmail(String? value) {
    if (value == null || value.isEmpty) {
      return _preferences.remove(AppPreferencesKeys.email);
    }
    return _preferences.setString(AppPreferencesKeys.email, value);
  }

  DateTime? get dateOfBirth {
    final value = _preferences.getString(AppPreferencesKeys.dateOfBirth);
    if (value == null) return null;
    final parsed = DateTime.tryParse(value);
    if (parsed == null || parsed.toIso8601String().split('T').first != value) {
      throw FormatException('Invalid saved date of birth: $value');
    }
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  Future<bool> setDateOfBirth(DateTime? value) {
    if (value == null) {
      return _preferences.remove(AppPreferencesKeys.dateOfBirth);
    }
    final dateOnly = DateTime(value.year, value.month, value.day);
    return _preferences.setString(
      AppPreferencesKeys.dateOfBirth,
      dateOnly.toIso8601String().split('T').first,
    );
  }

  bool get isDarkMode =>
      _preferences.getBool(AppPreferencesKeys.darkMode) ?? false;

  Future<bool> setDarkMode(bool value) {
    return _preferences.setBool(AppPreferencesKeys.darkMode, value);
  }

  bool get notificationsEnabled =>
      _preferences.getBool(AppPreferencesKeys.notificationsEnabled) ?? false;

  Future<bool> setNotificationsEnabled(bool value) {
    return _preferences.setBool(AppPreferencesKeys.notificationsEnabled, value);
  }

  MeasurementUnit get measurementUnit {
    final savedValue = _preferences.getString(
      AppPreferencesKeys.measurementUnit,
    );
    return MeasurementUnit.values.firstWhere(
      (unit) => unit.name == savedValue,
      orElse: () => MeasurementUnit.metric,
    );
  }

  Future<bool> setMeasurementUnit(MeasurementUnit value) {
    return _preferences.setString(
      AppPreferencesKeys.measurementUnit,
      value.name,
    );
  }
}

class AppPreferencesKeys {
  static const name = 'name';
  static const email = 'email';
  static const dateOfBirth = 'date_of_birth';
  static const darkMode = 'dark_mode';
  static const notificationsEnabled = 'notifications_enabled';
  static const measurementUnit = 'measurement_unit';
}
