import 'package:flutter_app_copilot/flutter_app_copilot.dart';

final class SetProfileEmailParams {
  const SetProfileEmailParams({required this.email});

  final String email;

  factory SetProfileEmailParams.fromJson(Map<String, dynamic> json) {
    return SetProfileEmailParams(email: json['email'] as String);
  }

  static FunctionParameter toFunctionParameter() {
    return const FunctionParameter(
      key: 'email',
      value: FunctionParameterValue(
        type: FunctionParameterType.string,
        description:
            'Email address to save. Send an empty string to clear the saved email.',
      ),
    );
  }
}
