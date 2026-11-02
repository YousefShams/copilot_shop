import 'package:flutter_app_copilot/flutter_app_copilot.dart';

final class SearchProductsParams {
  const SearchProductsParams({required this.query});

  final String query;

  factory SearchProductsParams.fromJson(Map<String, dynamic> json) {
    return SearchProductsParams(query: json['query'] as String);
  }

  static FunctionParameter toFunctionParameter() {
    return const FunctionParameter(
      key: 'query',
      value: FunctionParameterValue(
        type: FunctionParameterType.string,
        description: 'Words to match against product names, descriptions, and keywords.',
      ),
    );
  }
}
