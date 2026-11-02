import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';

final class ProductsState {
  const ProductsState({
    this.products = const [],
    this.query = '',
    this.isLoading = false,
    this.failure,
  });

  final List<Product> products;
  final String query;
  final bool isLoading;
  final ProductsFailure? failure;
}
