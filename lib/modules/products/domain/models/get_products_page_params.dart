import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/domain/products_constants.dart';

final class GetProductsPageParams {
  const GetProductsPageParams({
    this.query = '',
    required this.pageIndex,
    this.pageSize = ProductsConstants.pageSize,
  });

  static const pageIndexKey = 'pageIndex';
  static const queryKey = 'query';
  static const pageSizeKey = 'pageSize';

  final String query;
  final int pageIndex;
  final int pageSize;

  factory GetProductsPageParams.fromJson(Map<String, dynamic> json) {
    final pageIndex = json[pageIndexKey];
    if (pageIndex is! int) {
      throw FormatException('"$pageIndexKey" must be an integer.');
    }
    final pageSize = json[pageSizeKey];
    if (pageSize != null && pageSize is! int) {
      throw FormatException('"$pageSizeKey" must be an integer.');
    }
    return GetProductsPageParams(
      query: json[queryKey] as String? ?? '',
      pageIndex: pageIndex,
      pageSize: pageSize ?? ProductsConstants.pageSize,
    );
  }

  static List<FunctionParameter> toFunctionParameters() {
    return [
      const FunctionParameter(
        key: pageIndexKey,
        value: FunctionParameterValue(
          type: FunctionParameterType.integer,
          description:
              'Zero-based page index. Use 0 for the first page, then 1, 2, and so on.',
        ),
      ),
      const FunctionParameter(
        key: queryKey,
        value: FunctionParameterValue(
          type: FunctionParameterType.string,
          description:
              'Optional search words to filter names, descriptions, and keywords.',
        ),
      ),
      const FunctionParameter(
        key: pageSizeKey,
        value: FunctionParameterValue(
          type: FunctionParameterType.integer,
          description:
              'How many products to return on this page. Defaults to 10.',
        ),
      ),
    ];
  }
}
