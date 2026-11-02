import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';

class WatchMeasurementUnitUseCase {
  WatchMeasurementUnitUseCase(this._repository);

  final UserPreferencesRepository _repository;

  Stream<MeasurementUnit> call() => _repository.watchMeasurementUnit();
}
