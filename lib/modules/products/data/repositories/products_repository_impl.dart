import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/data/datasources/hardcoded_products_data_source.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  const ProductsRepositoryImpl(this._dataSource);

  final HardcodedProductsDataSource _dataSource;

  @override
  Future<Either<ProductsFailure, List<Product>>> getAllProducts() async {
    try {
      return Right(await _dataSource.getProducts());
    } catch (error, stackTrace) {
      return Left(
        ProductsFailure('Failed to load products', error, stackTrace),
      );
    }
  }

  @override
  Future<Either<ProductsFailure, List<Product>>> searchProducts(
    String query,
  ) async {
    final result = await getAllProducts();
    return result.fold(Left.new, (products) {
      final normalizedQuery = query.trim().toLowerCase();
      if (normalizedQuery.isEmpty) return Right(products);
      return Right(
        products
            .where(
              (product) =>
                  product.name.toLowerCase().contains(normalizedQuery) ||
                  product.description.toLowerCase().contains(normalizedQuery),
            )
            .toList(growable: false),
      );
    });
  }

  @override
  Future<Either<ProductsFailure, Product>> getProductDetails(
    String productId,
  ) async {
    final result = await getAllProducts();
    return result.fold(Left.new, (products) {
      for (final product in products) {
        if (product.id == productId) return Right(product);
      }
      return Left(ProductNotFoundFailure(productId));
    });
  }
}
