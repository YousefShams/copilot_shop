import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:ai_operator_app/modules/products/domain/models/search_products_params.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';

class SearchProductsUseCase
    implements
        AiExecutableAction<
          SearchProductsParams,
          List<Product>,
          ProductsFailure
        > {
  SearchProductsUseCase(this._repository);

  final ProductsRepository _repository;

  @override
  Future<Either<ProductsFailure, List<Product>>> execute(
    SearchProductsParams input,
  ) {
    return _repository.searchProducts(input.query);
  }
}
