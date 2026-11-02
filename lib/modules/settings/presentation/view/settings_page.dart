import 'package:ai_operator_app/core/initializer/app_initializer.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_dark_mode_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_measurement_unit_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_notifications_enabled_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/watch_dark_mode_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/watch_measurement_unit_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/watch_notifications_enabled_usecase.dart';
import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';
import 'package:ai_operator_app/modules/settings/presentation/viewmodel/settings_state.dart'
    show SettingsState, SettingsError, SettingsLoading;
import 'package:ai_operator_app/modules/settings/presentation/viewmodel/settings_viewmodel.dart';
import 'package:ai_operator_app/shared/components/app_snackbar.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppInitializer.userPreferencesRepository;
    return BlocProvider(
      create: (_) => SettingsViewModel(
        watchDarkMode: WatchDarkModeUseCase(repository),
        setDarkMode: SetDarkModeUseCase(repository),
        watchNotificationsEnabled: WatchNotificationsEnabledUseCase(repository),
        setNotificationsEnabled: SetNotificationsEnabledUseCase(repository),
        watchMeasurementUnit: WatchMeasurementUnitUseCase(repository),
        setMeasurementUnit: SetMeasurementUnitUseCase(repository),
      ),
      child: BlocConsumer<SettingsViewModel, SettingsState>(
        listener: (context, state) {
          if (state is SettingsError) {
            AppSnackBar.showError(context, state.error.toString());
          }
        },
        builder: (context, state) {
          final textTheme = Theme.of(context).textTheme;
          final isLoading = state is SettingsLoading;
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
            body: ListView(
              padding: const EdgeInsets.all(
                AppSpacing.defaultHorizontalPadding,
              ),
              children: [
                Text(AppStrings.settingsBody, style: textTheme.bodyLarge),
                SizedBox(height: AppSpacing.lg),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    AppStrings.darkModeTitle,
                    style: textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    AppStrings.darkModeSubtitle,
                    style: textTheme.bodySmall,
                  ),
                  value: state.isDarkModeEnabled,
                  onChanged: isLoading
                      ? null
                      : (value) => context
                            .read<SettingsViewModel>()
                            .setDarkMode(value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    AppStrings.notificationsTitle,
                    style: textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    AppStrings.notificationsSubtitle,
                    style: textTheme.bodySmall,
                  ),
                  value: state.areNotificationsEnabled,
                  onChanged: isLoading
                      ? null
                      : (value) => context
                            .read<SettingsViewModel>()
                            .setNotificationsEnabled(value),
                ),
                SizedBox(height: AppSpacing.md),
                InputDecorator(
                  decoration: const InputDecoration(
                    labelText: AppStrings.measurementUnitTitle,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<MeasurementUnit>(
                      value: state.measurementUnit,
                      isExpanded: true,
                      onChanged: isLoading
                          ? null
                          : (unit) {
                              if (unit != null) {
                                context
                                    .read<SettingsViewModel>()
                                    .setMeasurementUnit(unit);
                              }
                            },
                      items: const [
                        DropdownMenuItem(
                          value: MeasurementUnit.metric,
                          child: Text(AppStrings.metricUnit),
                        ),
                        DropdownMenuItem(
                          value: MeasurementUnit.imperial,
                          child: Text(AppStrings.imperialUnit),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
