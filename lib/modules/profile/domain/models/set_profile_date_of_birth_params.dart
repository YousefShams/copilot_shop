import 'package:flutter_app_copilot/flutter_app_copilot.dart';

final class SetProfileDateOfBirthParams {
  const SetProfileDateOfBirthParams({required this.dateOfBirth});

  final DateTime? dateOfBirth;

  factory SetProfileDateOfBirthParams.fromJson(Map<String, dynamic> json) {
    final value = json['dateOfBirth'] as String;
    if (value.isEmpty) {
      return const SetProfileDateOfBirthParams(dateOfBirth: null);
    }

    final parsed = DateTime.tryParse(value);
    if (parsed == null || parsed.toIso8601String().split('T').first != value) {
      throw FormatException('Expected a date in yyyy-MM-dd format.');
    }
    return SetProfileDateOfBirthParams(
      dateOfBirth: DateTime(parsed.year, parsed.month, parsed.day),
    );
  }

  static FunctionParameter toFunctionParameter() {
    return const FunctionParameter(
      key: 'dateOfBirth',
      value: FunctionParameterValue(
        type: FunctionParameterType.string,
        description:
            'Date of birth in yyyy-MM-dd format. Send an empty string to clear it.',
      ),
    );
  }
}
