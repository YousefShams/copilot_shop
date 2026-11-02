import 'dart:async';

import 'package:ai_operator_app/modules/profile/domain/models/set_profile_name_params.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_email_params.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_date_of_birth_params.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_email_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_date_of_birth_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_name_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/watch_profile_email_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/watch_profile_date_of_birth_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/watch_profile_name_usecase.dart';
import 'package:ai_operator_app/modules/profile/presentation/viewmodel/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileViewModel extends Cubit<ProfileState> {
  ProfileViewModel({
    required WatchProfileNameUseCase watchProfileName,
    required SetProfileNameUseCase setProfileName,
    required WatchProfileEmailUseCase watchProfileEmail,
    required SetProfileEmailUseCase setProfileEmail,
    required WatchProfileDateOfBirthUseCase watchProfileDateOfBirth,
    required SetProfileDateOfBirthUseCase setProfileDateOfBirth,
  }) : _watchProfileName = watchProfileName,
       _setProfileName = setProfileName,
       _watchProfileEmail = watchProfileEmail,
       _setProfileEmail = setProfileEmail,
       _watchProfileDateOfBirth = watchProfileDateOfBirth,
       _setProfileDateOfBirth = setProfileDateOfBirth,
       super(ProfileInitial()) {
    _profileNameSubscription = _watchProfileName.call().listen(
      _onProfileNameChanged,
    );
    _profileEmailSubscription = _watchProfileEmail.call().listen(
      _onProfileEmailChanged,
      onError: _onWatchError,
    );
    _profileDateOfBirthSubscription = _watchProfileDateOfBirth.call().listen(
      _onProfileDateOfBirthChanged,
      onError: _onWatchError,
    );
  }

  final WatchProfileNameUseCase _watchProfileName;
  final SetProfileNameUseCase _setProfileName;
  final WatchProfileEmailUseCase _watchProfileEmail;
  final SetProfileEmailUseCase _setProfileEmail;
  final WatchProfileDateOfBirthUseCase _watchProfileDateOfBirth;
  final SetProfileDateOfBirthUseCase _setProfileDateOfBirth;
  StreamSubscription<String?>? _profileNameSubscription;
  StreamSubscription<String?>? _profileEmailSubscription;
  StreamSubscription<DateTime?>? _profileDateOfBirthSubscription;

  void _onProfileEmailChanged(String? email) {
    if (isClosed || state is ProfileError) return;
    emit(
      ProfileLoaded(
        name: state.name,
        email: email ?? '',
        dateOfBirth: state.dateOfBirth,
      ),
    );
  }

  void _onProfileDateOfBirthChanged(DateTime? dateOfBirth) {
    if (isClosed) return;
    emit(
      ProfileLoaded(
        name: state.name,
        email: state.email,
        dateOfBirth: dateOfBirth,
      ),
    );
  }

  void _onWatchError(Object error) {
    if (isClosed) return;
    emit(
      ProfileError(
        name: state.name,
        email: state.email,
        dateOfBirth: state.dateOfBirth,
        error: error is Error ? error : StateError(error.toString()),
      ),
    );
  }

  void _onProfileNameChanged(String? name) {
    if (isClosed || state is ProfileError) {
      return;
    }
    emit(
      ProfileLoaded(
        name: name ?? '',
        email: state.email,
        dateOfBirth: state.dateOfBirth,
      ),
    );
  }

  Future<void> setName(String name) async {
    if (isClosed) return;
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }
    emit(
      ProfileLoading(
        name: state.name,
        email: state.email,
        dateOfBirth: state.dateOfBirth,
      ),
    );
    final result = await _setProfileName.execute(
      SetProfileNameParams(name: trimmed),
    );
    if (isClosed) return;
    result.fold(_emitError, (_) {});
  }

  Future<void> setEmail(String email) async {
    if (isClosed) return;
    _emitLoading();
    final result = await _setProfileEmail.execute(
      SetProfileEmailParams(email: email),
    );
    if (isClosed) return;
    result.fold(_emitError, (_) {});
  }

  Future<void> setDateOfBirth(DateTime? dateOfBirth) async {
    if (isClosed) return;
    _emitLoading();
    final result = await _setProfileDateOfBirth.execute(
      SetProfileDateOfBirthParams(dateOfBirth: dateOfBirth),
    );
    if (isClosed) return;
    result.fold(_emitError, (_) {});
  }

  void _emitLoading() {
    if (isClosed) return;
    emit(
      ProfileLoading(
        name: state.name,
        email: state.email,
        dateOfBirth: state.dateOfBirth,
      ),
    );
  }

  void _emitError(Error error) {
    if (isClosed) return;
    emit(
      ProfileError(
        name: state.name,
        email: state.email,
        dateOfBirth: state.dateOfBirth,
        error: error,
      ),
    );
  }

  @override
  Future<void> close() async {
    await Future.wait([
      _profileNameSubscription?.cancel() ?? Future<void>.value(),
      _profileEmailSubscription?.cancel() ?? Future<void>.value(),
      _profileDateOfBirthSubscription?.cancel() ?? Future<void>.value(),
    ]);
    await super.close();
  }
}
