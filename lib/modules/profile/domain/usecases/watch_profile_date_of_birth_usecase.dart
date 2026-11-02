import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';

class WatchProfileDateOfBirthUseCase {
  WatchProfileDateOfBirthUseCase(this._repository);

  final UserPreferencesRepository _repository;

  Stream<DateTime?> call() => _repository.watchProfileDateOfBirth();
}
