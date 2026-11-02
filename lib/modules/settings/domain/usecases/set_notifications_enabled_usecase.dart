import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/failures/user_preferences_failure.dart';
import 'package:ai_operator_app/core/domain/models/unit.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_notifications_enabled_params.dart';

class SetNotificationsEnabledUseCase
    implements
        AiExecutableAction<
          SetNotificationsEnabledParams,
          Unit,
          UserPreferencesFailure
        > {
  SetNotificationsEnabledUseCase(this._repository);

  final UserPreferencesRepository _repository;

  @override
  Future<Either<UserPreferencesFailure, Unit>> execute(
    SetNotificationsEnabledParams input,
  ) async {
    try {
      await _repository.saveNotificationsEnabled(input.enabled);
      return const Right(Unit.unit);
    } catch (error, stackTrace) {
      return Left(
        UserPreferencesFailure(
          'Failed to save notification preference',
          error,
          stackTrace,
        ),
      );
    }
  }
}
