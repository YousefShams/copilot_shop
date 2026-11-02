import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';

final class ProductDetailsState {
  const ProductDetailsState({
    this.product,
    this.isLoading = false,
    this.failure,
  });

  final Product? product;
  final bool isLoading;
  final ProductsFailure? failure;
}
