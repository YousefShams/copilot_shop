import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/models/measurement_unit.dart';

final class SetMeasurementUnitParams {
  const SetMeasurementUnitParams({required this.unit});

  final MeasurementUnit unit;

  factory SetMeasurementUnitParams.fromJson(Map<String, dynamic> json) {
    final value = json['unit'] as String;
    final unit = switch (value) {
      'metric' => MeasurementUnit.metric,
      'imperial' => MeasurementUnit.imperial,
      _ => throw FormatException('Unknown measurement unit: $value'),
    };
    return SetMeasurementUnitParams(unit: unit);
  }

  static FunctionParameter toFunctionParameter() {
    return const FunctionParameter(
      key: 'unit',
      value: FunctionParameterValue(
        type: FunctionParameterType.string,
        description: 'Measurement unit to save.',
        possibleValues: ['metric', 'imperial'],
      ),
    );
  }
}
