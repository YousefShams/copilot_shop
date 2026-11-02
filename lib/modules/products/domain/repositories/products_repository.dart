import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';

abstract interface class ProductsRepository {
  Future<Either<ProductsFailure, List<Product>>> getAllProducts();

  Future<Either<ProductsFailure, List<Product>>> searchProducts(String query);

  Future<Either<ProductsFailure, Product>> getProductDetails(String productId);
}
