import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/navigation/app_routes.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_name_params.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_email_params.dart';
import 'package:ai_operator_app/modules/profile/domain/models/set_profile_date_of_birth_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_dark_mode_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_measurement_unit_params.dart';
import 'package:ai_operator_app/modules/settings/domain/models/set_notifications_enabled_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/get_product_details_params.dart';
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

  static const _locationParameterValue = FunctionParameterValue(
    type: FunctionParameterType.string,
    description: 'App route path to open.',
    possibleValues: _routePaths,
  );

  static const _locationParameter = FunctionParameter(
    key: 'location',
    value: _locationParameterValue,
  );

  static const _pathParametersParameter = FunctionParameter(
    key: 'pathParameters',
    value: FunctionParameterValue(
      type: FunctionParameterType.object,
      description:
          'String values for placeholders in location, keyed by placeholder name.',
      additionalProperties: FunctionParameterValue(
        type: FunctionParameterType.string,
        description: 'Value for one route placeholder.',
      ),
    ),
  );

  static const _navigationOptionalParameters = ['pathParameters'];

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
      name: AIFunctionName.getAllProducts.name,
      description: 'Returns every product in the local demo catalog.',
    ),
    FunctionDefinition(
      name: AIFunctionName.searchProducts.name,
      description:
          'Searches product names and descriptions for matching words.',
      parameters: [SearchProductsParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.getProductDetails.name,
      description: 'Returns details for one product by its ID.',
      parameters: [GetProductDetailsParams.toFunctionParameter()],
    ),
    FunctionDefinition(
      name: AIFunctionName.navigateGo.name,
      description:
          'Navigates to a route using go (replaces the current route).',
      parameters: [_locationParameter, _pathParametersParameter],
      optionalParameters: _navigationOptionalParameters,
    ),
    FunctionDefinition(
      name: AIFunctionName.navigatePush.name,
      description: 'Pushes a route onto the navigation stack.',
      parameters: [_locationParameter, _pathParametersParameter],
      optionalParameters: _navigationOptionalParameters,
    ),
    FunctionDefinition(
      name: AIFunctionName.navigateReplace.name,
      description: 'Replaces the top route on the navigation stack.',
      parameters: [_locationParameter, _pathParametersParameter],
      optionalParameters: _navigationOptionalParameters,
    ),
    FunctionDefinition(
      name: AIFunctionName.navigatePop.name,
      description: 'Pops the current route off the navigation stack.',
    ),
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
  getAllProducts,
  searchProducts,
  getProductDetails,
  navigateGo,
  navigatePush,
  navigateReplace,
  navigatePop;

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
    AIFunctionName.getAllProducts => 'getAllProducts',
    AIFunctionName.searchProducts => 'searchProducts',
    AIFunctionName.getProductDetails => 'getProductDetails',
    AIFunctionName.navigateGo => 'navigateGo',
    AIFunctionName.navigatePush => 'navigatePush',
    AIFunctionName.navigateReplace => 'navigateReplace',
    AIFunctionName.navigatePop => 'navigatePop',
  };
}
