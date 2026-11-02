import 'package:flutter_app_copilot/flutter_app_copilot.dart';

final class SetNotificationsEnabledParams {
  const SetNotificationsEnabledParams({required this.enabled});

  final bool enabled;

  factory SetNotificationsEnabledParams.fromJson(Map<String, dynamic> json) {
    return SetNotificationsEnabledParams(enabled: json['enabled'] as bool);
  }

  static FunctionParameter toFunctionParameter() {
    return const FunctionParameter(
      key: 'enabled',
      value: FunctionParameterValue(
        type: FunctionParameterType.boolean,
        description: 'True to save notifications as enabled, false to disable.',
      ),
    );
  }
}
