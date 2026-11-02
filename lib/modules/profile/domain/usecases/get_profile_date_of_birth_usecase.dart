import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/failures/user_preferences_failure.dart';
import 'package:ai_operator_app/core/domain/models/no_params.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';

class GetProfileDateOfBirthUseCase
    implements AiExecutableAction<NoParams, String, UserPreferencesFailure> {
  GetProfileDateOfBirthUseCase(this._repository);

  final UserPreferencesRepository _repository;

  @override
  Future<Either<UserPreferencesFailure, String>> execute(NoParams input) async {
    try {
      final date = _repository.profileDateOfBirth;
      if (date == null) return const Right('');

      final year = date.year.toString().padLeft(4, '0');
      final month = date.month.toString().padLeft(2, '0');
      final day = date.day.toString().padLeft(2, '0');
      return Right('$year-$month-$day');
    } catch (error, stackTrace) {
      return Left(
        UserPreferencesFailure(
          'Failed to load profile date of birth',
          error,
          stackTrace,
        ),
      );
    }
  }
}
