sealed class ProfileState {
  final String name;
  final String email;
  final DateTime? dateOfBirth;

  ProfileState({
    required this.name,
    required this.email,
    required this.dateOfBirth,
  });
}

class ProfileInitial extends ProfileState {
  ProfileInitial({super.name = '', super.email = '', super.dateOfBirth});
}

class ProfileLoading extends ProfileState {
  ProfileLoading({
    required super.name,
    required super.email,
    required super.dateOfBirth,
  });
}

class ProfileLoaded extends ProfileState {
  ProfileLoaded({
    required super.name,
    required super.email,
    required super.dateOfBirth,
  });
}

class ProfileError extends ProfileState {
  final Error error;

  ProfileError({
    required super.name,
    required super.email,
    required super.dateOfBirth,
    required this.error,
  });
}
