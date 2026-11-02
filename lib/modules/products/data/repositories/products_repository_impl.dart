import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/data/datasources/hardcoded_products_data_source.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:ai_operator_app/modules/products/domain/models/products_page_result.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  const ProductsRepositoryImpl(this._dataSource);

  final HardcodedProductsDataSource _dataSource;

  @override
  Future<Either<ProductsFailure, ProductsPageResult>> getProductsPage({
    required int pageIndex,
    required int pageSize,
    String query = '',
  }) async {
    if (pageIndex < 0 || pageSize < 1) {
      return Left(
        ProductsFailure('Invalid page: index=$pageIndex size=$pageSize'),
      );
    }

    final filtered = await _loadFilteredProducts(query);
    return filtered.map((products) {
      final totalCount = products.length;
      final start = pageIndex * pageSize;
      if (start >= totalCount) {
        return ProductsPageResult(
          items: const [],
          totalCount: totalCount,
          pageIndex: pageIndex,
          pageSize: pageSize,
        );
      }
      final end = start + pageSize;
      return ProductsPageResult(
        items: products.sublist(start, end > totalCount ? totalCount : end),
        totalCount: totalCount,
        pageIndex: pageIndex,
        pageSize: pageSize,
      );
    });
  }

  @override
  Future<Either<ProductsFailure, List<Product>>> searchProducts(
    String query,
  ) async {
    return _loadFilteredProducts(query);
  }

  Future<Either<ProductsFailure, List<Product>>> _loadFilteredProducts(
    String query,
  ) async {
    try {
      final products = await _dataSource.getProducts();
      final normalizedQuery = query.trim().toLowerCase();
      if (normalizedQuery.isEmpty) {
        return Right(List<Product>.unmodifiable(products));
      }
      return Right(
        products
            .where((product) => _matchesQuery(product, normalizedQuery))
            .toList(growable: false),
      );
    } catch (error, stackTrace) {
      return Left(
        ProductsFailure('Failed to load products', error, stackTrace),
      );
    }
  }

  @override
  Future<Either<ProductsFailure, Product>> getProductDetails(
    String productId,
  ) async {
    final result = await _loadFilteredProducts('');
    return result.fold(Left.new, (products) {
      for (final product in products) {
        if (product.id == productId) return Right(product);
      }
      return Left(ProductNotFoundFailure(productId));
    });
  }

  bool _matchesQuery(Product product, String normalizedQuery) {
    if (normalizedQuery.isEmpty) return true;
    if (product.name.toLowerCase().contains(normalizedQuery)) return true;
    if (product.description.toLowerCase().contains(normalizedQuery)) {
      return true;
    }
    for (final keyword in product.similarKeywords) {
      if (keyword.toLowerCase().contains(normalizedQuery)) return true;
    }
    return false;
  }
}
