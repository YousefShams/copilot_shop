import 'package:ai_operator_app/core/domain/models/no_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/search_products_params.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_all_products_usecase.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/search_products_usecase.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/products_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsViewModel extends Cubit<ProductsState> {
  ProductsViewModel({
    required GetAllProductsUseCase getAllProducts,
    required SearchProductsUseCase searchProducts,
  }) : _getAllProducts = getAllProducts,
       _searchProducts = searchProducts,
       super(const ProductsState(isLoading: true)) {
    loadProducts();
  }

  final GetAllProductsUseCase _getAllProducts;
  final SearchProductsUseCase _searchProducts;
  int _requestId = 0;

  Future<void> loadProducts() => _load('');

  Future<void> searchProducts(String query) => _load(query);

  Future<void> _load(String query) async {
    if (isClosed) return;
    final requestId = ++_requestId;
    emit(
      ProductsState(products: state.products, query: query, isLoading: true),
    );

    final normalizedQuery = query.trim();
    final result = normalizedQuery.isEmpty
        ? await _getAllProducts.execute(const NoParams())
        : await _searchProducts.execute(
            SearchProductsParams(query: normalizedQuery),
          );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(
        ProductsState(products: state.products, query: query, failure: failure),
      ),
      (products) => emit(ProductsState(products: products, query: query)),
    );
  }

  @override
  Future<void> close() {
    _requestId++;
    return super.close();
  }
}
