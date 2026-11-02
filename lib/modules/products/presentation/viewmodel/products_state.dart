import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';

final class ProductsState {
  const ProductsState({
    this.products = const [],
    this.query = '',
    this.totalCount = 0,
    this.pageIndex = 0,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.failure,
  });

  final List<Product> products;
  final String query;
  final int totalCount;
  final int pageIndex;
  final bool isLoading;
  final bool isLoadingMore;
  final ProductsFailure? failure;

  bool get hasMore => products.length < totalCount;

  ProductsState copyWith({
    List<Product>? products,
    String? query,
    int? totalCount,
    int? pageIndex,
    bool? isLoading,
    bool? isLoadingMore,
    ProductsFailure? failure,
    bool clearFailure = false,
  }) {
    return ProductsState(
      products: products ?? this.products,
      query: query ?? this.query,
      totalCount: totalCount ?? this.totalCount,
      pageIndex: pageIndex ?? this.pageIndex,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      failure: clearFailure ? null : failure ?? this.failure,
    );
  }
}
