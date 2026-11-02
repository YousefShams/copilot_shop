import 'dart:async';

import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';
import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';
import 'package:ai_operator_app/core/storage/app_preferences.dart';

class UserPreferencesRepositoryImpl implements UserPreferencesRepository {
  UserPreferencesRepositoryImpl(this._appPreferences);

  final AppPreferences _appPreferences;
  final StreamController<String?> _profileNameUpdates =
      StreamController<String?>.broadcast();
  final StreamController<String?> _profileEmailUpdates =
      StreamController<String?>.broadcast();
  final StreamController<DateTime?> _profileDateOfBirthUpdates =
      StreamController<DateTime?>.broadcast();
  final StreamController<bool> _darkModeUpdates =
      StreamController<bool>.broadcast();
  final StreamController<bool> _notificationsUpdates =
      StreamController<bool>.broadcast();
  final StreamController<MeasurementUnit> _measurementUnitUpdates =
      StreamController<MeasurementUnit>.broadcast();

  @override
  String? get profileName => _appPreferences.name;

  @override
  Stream<String?> watchProfileName() async* {
    yield _appPreferences.name;
    yield* _profileNameUpdates.stream;
  }

  @override
  Future<void> saveProfileName(String name) async {
    await _appPreferences.setName(name);
    _profileNameUpdates.add(name);
  }

  @override
  String? get profileEmail => _appPreferences.email;

  @override
  Stream<String?> watchProfileEmail() async* {
    yield _appPreferences.email;
    yield* _profileEmailUpdates.stream;
  }

  @override
  Future<void> saveProfileEmail(String? email) async {
    await _appPreferences.setEmail(email);
    _profileEmailUpdates.add(email);
  }

  @override
  DateTime? get profileDateOfBirth => _appPreferences.dateOfBirth;

  @override
  Stream<DateTime?> watchProfileDateOfBirth() async* {
    yield _appPreferences.dateOfBirth;
    yield* _profileDateOfBirthUpdates.stream;
  }

  @override
  Future<void> saveProfileDateOfBirth(DateTime? dateOfBirth) async {
    await _appPreferences.setDateOfBirth(dateOfBirth);
    _profileDateOfBirthUpdates.add(dateOfBirth);
  }

  @override
  bool get isDarkModeEnabled => _appPreferences.isDarkMode;

  @override
  Stream<bool> watchDarkModeEnabled() async* {
    yield _appPreferences.isDarkMode;
    yield* _darkModeUpdates.stream;
  }

  @override
  Future<void> saveDarkModeEnabled(bool enabled) async {
    await _appPreferences.setDarkMode(enabled);
    _darkModeUpdates.add(enabled);
  }

  @override
  bool get notificationsEnabled => _appPreferences.notificationsEnabled;

  @override
  Stream<bool> watchNotificationsEnabled() async* {
    yield _appPreferences.notificationsEnabled;
    yield* _notificationsUpdates.stream;
  }

  @override
  Future<void> saveNotificationsEnabled(bool enabled) async {
    await _appPreferences.setNotificationsEnabled(enabled);
    _notificationsUpdates.add(enabled);
  }

  @override
  MeasurementUnit get measurementUnit => _appPreferences.measurementUnit;

  @override
  Stream<MeasurementUnit> watchMeasurementUnit() async* {
    yield _appPreferences.measurementUnit;
    yield* _measurementUnitUpdates.stream;
  }

  @override
  Future<void> saveMeasurementUnit(MeasurementUnit unit) async {
    await _appPreferences.setMeasurementUnit(unit);
    _measurementUnitUpdates.add(unit);
  }
}
