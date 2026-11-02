import 'package:ai_operator_app/core/action_handler/ai_action_handler_impl.dart';
import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/data/repositories/user_preferences_repository_impl.dart';
import 'package:ai_operator_app/core/domain/repositories/user_preferences_repository.dart';
import 'package:ai_operator_app/core/domain/models/no_params.dart';
import 'package:ai_operator_app/core/domain/usecases/navigate_usecase.dart';
import 'package:ai_operator_app/core/navigation/app_router.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/get_profile_name_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/get_profile_email_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/get_profile_date_of_birth_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_name_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_email_usecase.dart';
import 'package:ai_operator_app/modules/profile/domain/usecases/set_profile_date_of_birth_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/get_dark_mode_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/get_measurement_unit_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/get_notifications_enabled_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_dark_mode_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_measurement_unit_usecase.dart';
import 'package:ai_operator_app/modules/settings/domain/usecases/set_notifications_enabled_usecase.dart';
import 'package:ai_operator_app/modules/products/data/datasources/hardcoded_products_data_source.dart';
import 'package:ai_operator_app/modules/products/data/repositories/products_repository_impl.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_all_products_usecase.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_product_details_usecase.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/search_products_usecase.dart';
import 'package:ai_operator_app/shared/ai/ai_functions_definitions_list.dart';
import 'package:ai_operator_app/core/storage/app_preferences.dart';
import 'package:flutter/material.dart';

ValueNotifier<ThemeMode> appThemeMode = ValueNotifier<ThemeMode>(
  ThemeMode.light,
);

class AppInitializer {
  static final UserPreferencesRepository userPreferencesRepository =
      UserPreferencesRepositoryImpl(AppPreferences());
  static final ProductsRepository productsRepository = ProductsRepositoryImpl(
    const HardcodedProductsDataSource(),
  );

  static Future<void> initialize() async {
    await AppPreferences.initialize();
    final themeMode = await loadThemeMode();
    appThemeMode.value = themeMode;
    await initializeAI();
  }

  static Future<ThemeMode> loadThemeMode() async {
    final darkMode = await GetDarkModeUseCase(
      userPreferencesRepository,
    ).execute(NoParams());
    final isDarkMode = darkMode.fold((_) => false, (value) => value.enabled);
    return isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  /// The AI service the app uses. Set by [initializeAI].
  static late final AIService aiService;

  static Future<void> initializeAI() async {
    aiService = AIServiceFactory.create(
      provider: AIProvider.gemini,
      apiKey: const String.fromEnvironment('AI_API_KEY'),
      configuration: AIConfiguration(
        functionDefinitions: AIFunctionsDefinitionsList.all,
      ),
      actionHandler: AiActionHandlerImpl(
        actions: [
          GetProfileNameUseCase(userPreferencesRepository),
          SetProfileNameUseCase(userPreferencesRepository),
          GetProfileEmailUseCase(userPreferencesRepository),
          SetProfileEmailUseCase(userPreferencesRepository),
          GetProfileDateOfBirthUseCase(userPreferencesRepository),
          SetProfileDateOfBirthUseCase(userPreferencesRepository),
          GetDarkModeUseCase(userPreferencesRepository),
          SetDarkModeUseCase(userPreferencesRepository),
          GetNotificationsEnabledUseCase(userPreferencesRepository),
          SetNotificationsEnabledUseCase(userPreferencesRepository),
          GetMeasurementUnitUseCase(userPreferencesRepository),
          SetMeasurementUnitUseCase(userPreferencesRepository),
          GetAllProductsUseCase(productsRepository),
          SearchProductsUseCase(productsRepository),
          GetProductDetailsUseCase(productsRepository),
          NavigateUseCase(appRouter),
        ],
      ),
    );
  }
}
