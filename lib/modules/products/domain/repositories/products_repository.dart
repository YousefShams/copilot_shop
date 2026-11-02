import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:ai_operator_app/modules/products/domain/models/products_page_result.dart';

abstract interface class ProductsRepository {
  Future<Either<ProductsFailure, ProductsPageResult>> getProductsPage({
    required int pageIndex,
    required int pageSize,
    String query = '',
  });

  Future<Either<ProductsFailure, List<Product>>> searchProducts(String query);

  Future<Either<ProductsFailure, Product>> getProductDetails(String productId);
}
