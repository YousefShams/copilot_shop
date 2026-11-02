import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/failures/user_preferences_failure.dart';
import 'package:ai_operator_app/core/domain/models/unit.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_email_params.dart';

class SetProfileEmailUseCase
    implements
        AiExecutableAction<
          SetProfileEmailParams,
          Unit,
          UserPreferencesFailure
        > {
  SetProfileEmailUseCase(this._repository);

  final UserPreferencesRepository _repository;

  @override
  Future<Either<UserPreferencesFailure, Unit>> execute(
    SetProfileEmailParams input,
  ) async {
    try {
      final email = input.email.trim();
      await _repository.saveProfileEmail(email.isEmpty ? null : email);
      return const Right(Unit.unit);
    } catch (error, stackTrace) {
      return Left(
        UserPreferencesFailure(
          'Failed to save profile email',
          error,
          stackTrace,
        ),
      );
    }
  }
}
