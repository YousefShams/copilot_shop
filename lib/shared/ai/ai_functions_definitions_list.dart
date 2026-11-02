import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/navigation/app_routes.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_name_params.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_email_params.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_date_of_birth_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_dark_mode_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_measurement_unit_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_notifications_enabled_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/get_product_details_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/get_products_page_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/search_products_params.dart';

/// Registry of Gemini function definitions for every [AiExecutableAction] use case.
abstract final class AIFunctionsDefinitionsList {
  AIFunctionsDefinitionsList._();

  static const _routePaths = [
    AppRoutes.home,
    AppRoutes.profile,
    AppRoutes.settings,
    AppRoutes.products,
    AppRoutes.productDetails,
    AppRoutes.agent,
  ];

  static final List<FunctionDefinition> all = [
    FunctionDefinition(
      name: AIFunctionName.getProfileName.name,
      description: 'Reads the saved profile name from local preferences.',
    ),
    FunctionDefinition(
      name: AIFunctionName.setProfileName.name,
      description: 'Saves the profile name to local preferences.',
      parameters: [SetProfileNameParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getProfileEmail.name,
      description:
          'Reads the saved profile email. Returns an empty string when it is not set.',
    ),
    FunctionDefinition(
      name: AIFunctionName.setProfileEmail.name,
      description: 'Saves or clears the profile email in local preferences.',
      parameters: [SetProfileEmailParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getProfileDateOfBirth.name,
      description:
          'Reads the saved profile date of birth as yyyy-MM-dd, or an empty string when it is not set.',
    ),
    FunctionDefinition(
      name: AIFunctionName.setProfileDateOfBirth.name,
      description:
          'Saves or clears the profile date of birth in local preferences.',
      parameters: [SetProfileDateOfBirthParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getDarkMode.name,
      description: 'Reads whether dark mode is enabled.',
    ),
    FunctionDefinition(
      name: AIFunctionName.setDarkMode.name,
      description: 'Turns dark mode on or off.',
      parameters: [SetDarkModeParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getNotificationsEnabled.name,
      description: 'Reads the saved notification preference.',
    ),
    FunctionDefinition(
      name: AIFunctionName.setNotificationsEnabled.name,
      description: 'Saves the notification preference in local storage.',
      parameters: [SetNotificationsEnabledParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getMeasurementUnit.name,
      description: 'Reads the preferred measurement unit: metric or imperial.',
    ),
    FunctionDefinition(
      name: AIFunctionName.setMeasurementUnit.name,
      description: 'Saves the preferred measurement unit.',
      parameters: [SetMeasurementUnitParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getProductsPage.name,
      description:
          'Returns one page of products from the catalog. Start with '
          'pageIndex 0 and request the next page while the result says '
          'hasMore is true.',
      parameters: GetProductsPageParams.toFunctionParameters(),
      optionalParameters: [
        GetProductsPageParams.queryKey,
        GetProductsPageParams.pageSizeKey,
      ],
    ),
    FunctionDefinition(
      name: AIFunctionName.searchProducts.name,
      description:
          'Searches product names and descriptions for matching words.'
          'Sometimes the user may not know the exact product name or description, so you may need to search for similar products with similar keywords.',
      parameters: [SearchProductsParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getProductDetails.name,
      description: 'Returns details for one product by its ID.',
      parameters: [GetProductDetailsParams.toFunctionParameter()],
    ),
    ...navigationFunctionDefinitions(locations: _routePaths),
  ];
}

enum AIFunctionName {
  getProfileName,
  setProfileName,
  getProfileEmail,
  setProfileEmail,
  getProfileDateOfBirth,
  setProfileDateOfBirth,
  getDarkMode,
  setDarkMode,
  getNotificationsEnabled,
  setNotificationsEnabled,
  getMeasurementUnit,
  setMeasurementUnit,
  getProductsPage,
  searchProducts,
  getProductDetails;

  static AIFunctionName? tryParse(String name) {
    for (final function in values) {
      if (function.name == name) return function;
    }
    return null;
  }
}

extension AIFunctionNameExtension on AIFunctionName {
  String get name => switch (this) {
    AIFunctionName.getProfileName => 'getProfileName',
    AIFunctionName.setProfileName => 'setProfileName',
    AIFunctionName.getProfileEmail => 'getProfileEmail',
    AIFunctionName.setProfileEmail => 'setProfileEmail',
    AIFunctionName.getProfileDateOfBirth => 'getProfileDateOfBirth',
    AIFunctionName.setProfileDateOfBirth => 'setProfileDateOfBirth',
    AIFunctionName.getDarkMode => 'getDarkMode',
    AIFunctionName.setDarkMode => 'setDarkMode',
    AIFunctionName.getNotificationsEnabled => 'getNotificationsEnabled',
    AIFunctionName.setNotificationsEnabled => 'setNotificationsEnabled',
    AIFunctionName.getMeasurementUnit => 'getMeasurementUnit',
    AIFunctionName.setMeasurementUnit => 'setMeasurementUnit',
    AIFunctionName.getProductsPage => 'getProductsPage',
    AIFunctionName.searchProducts => 'searchProducts',
    AIFunctionName.getProductDetails => 'getProductDetails',
  };
}
