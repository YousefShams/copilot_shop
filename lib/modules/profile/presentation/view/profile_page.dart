import 'package:ai_operator_app/core/initializer/app_initializer.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_name_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_email_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_date_of_birth_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/watch_profile_name_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/watch_profile_email_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/watch_profile_date_of_birth_usecase.dart';
import 'package:ai_operator_app/modules/profile/presentation/view/components/profile_name_form.dart';
import 'package:ai_operator_app/modules/profile/presentation/view/components/profile_email_form.dart';
import 'package:ai_operator_app/modules/profile/presentation/view/components/profile_date_of_birth_form.dart';
import 'package:ai_operator_app/modules/profile/presentation/viewmodel/profile_state.dart'
    show ProfileState, ProfileError, ProfileLoading;
import 'package:ai_operator_app/modules/profile/presentation/viewmodel/profile_viewmodel.dart';
import 'package:ai_operator_app/shared/components/app_snackbar.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppInitializer.userPreferencesRepository;
    return BlocProvider(
      create: (_) => ProfileViewModel(
        watchProfileName: WatchProfileNameUseCase(repository),
        setProfileName: SetProfileNameUseCase(repository),
        watchProfileEmail: WatchProfileEmailUseCase(repository),
        setProfileEmail: SetProfileEmailUseCase(repository),
        watchProfileDateOfBirth: WatchProfileDateOfBirthUseCase(repository),
        setProfileDateOfBirth: SetProfileDateOfBirthUseCase(repository),
      ),
      child: BlocConsumer<ProfileViewModel, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError) {
            AppSnackBar.showError(context, state.error.toString());
          }
        },
        builder: (context, state) {
          final isLoading = state is ProfileLoading;
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.profileTitle)),
            body: ListView(
              padding: const EdgeInsets.all(
                AppSpacing.defaultHorizontalPadding,
              ),
              children: [
                ProfileNameForm(
                  savedName: state.name,
                  isLoading: isLoading,
                  onSave: context.read<ProfileViewModel>().setName,
                ),
                SizedBox(height: AppSpacing.lg),
                ProfileEmailForm(
                  savedEmail: state.email,
                  isLoading: isLoading,
                  onSave: context.read<ProfileViewModel>().setEmail,
                ),
                SizedBox(height: AppSpacing.lg),
                ProfileDateOfBirthForm(
                  dateOfBirth: state.dateOfBirth,
                  isLoading: isLoading,
                  onSave: context.read<ProfileViewModel>().setDateOfBirth,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
