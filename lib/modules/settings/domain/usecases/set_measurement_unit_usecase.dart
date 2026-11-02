import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/failures/user_preferences_failure.dart';
import 'package:ai_operator_app/core/domain/models/unit.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_measurement_unit_params.dart';

class SetMeasurementUnitUseCase
    implements
        AiExecutableAction<
          SetMeasurementUnitParams,
          Unit,
          UserPreferencesFailure
        > {
  SetMeasurementUnitUseCase(this._repository);

  final UserPreferencesRepository _repository;

  @override
  Future<Either<UserPreferencesFailure, Unit>> execute(
    SetMeasurementUnitParams input,
  ) async {
    try {
      await _repository.saveMeasurementUnit(input.unit);
      return const Right(Unit.unit);
    } catch (error, stackTrace) {
      return Left(
        UserPreferencesFailure(
          'Failed to save measurement unit',
          error,
          stackTrace,
        ),
      );
    }
  }
}
