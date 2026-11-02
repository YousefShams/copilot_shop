import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/failures/user_preferences_failure.dart';
import 'package:ai_operator_app/core/domain/models/unit.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_date_of_birth_params.dart';

class SetProfileDateOfBirthUseCase
    implements
        AiExecutableAction<
          SetProfileDateOfBirthParams,
          Unit,
          UserPreferencesFailure
        > {
  SetProfileDateOfBirthUseCase(this._repository);

  final UserPreferencesRepository _repository;

  @override
  Future<Either<UserPreferencesFailure, Unit>> execute(
    SetProfileDateOfBirthParams input,
  ) async {
    try {
      final date = input.dateOfBirth;
      final dateOnly = date == null
          ? null
          : DateTime(date.year, date.month, date.day);
      await _repository.saveProfileDateOfBirth(dateOnly);
      return const Right(Unit.unit);
    } catch (error, stackTrace) {
      return Left(
        UserPreferencesFailure(
          'Failed to save profile date of birth',
          error,
          stackTrace,
        ),
      );
    }
  }
}
