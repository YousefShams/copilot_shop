import 'package:flutter_app_copilot/flutter_app_copilot.dart';

final class GetProductDetailsParams {
  const GetProductDetailsParams({required this.productId});

  final String productId;

  factory GetProductDetailsParams.fromJson(Map<String, dynamic> json) {
    return GetProductDetailsParams(productId: json['productId'] as String);
  }

  static FunctionParameter toFunctionParameter() {
    return const FunctionParameter(
      key: 'productId',
      value: FunctionParameterValue(
        type: FunctionParameterType.string,
        description: 'ID of the product to retrieve.',
      ),
    );
  }
}
