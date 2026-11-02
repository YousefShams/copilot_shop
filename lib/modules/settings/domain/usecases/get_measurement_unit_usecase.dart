import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/failures/user_preferences_failure.dart';
import 'package:ai_operator_app/core/domain/models/no_params.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';

class GetMeasurementUnitUseCase
    implements AiExecutableAction<NoParams, String, UserPreferencesFailure> {
  GetMeasurementUnitUseCase(this._repository);

  final UserPreferencesRepository _repository;

  @override
  Future<Either<UserPreferencesFailure, String>> execute(NoParams input) async {
    try {
      return Right(_repository.measurementUnit.name);
    } catch (error, stackTrace) {
      return Left(
        UserPreferencesFailure(
          'Failed to load measurement unit',
          error,
          stackTrace,
        ),
      );
    }
  }
}
