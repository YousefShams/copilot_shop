import 'package:ai_operator_app/modules/products/domain/models/get_products_page_params.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_products_page_usecase.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/products_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsViewModel extends Cubit<ProductsState> {
  ProductsViewModel({required GetProductsPageUseCase getProductsPage})
    : _getProductsPage = getProductsPage,
      super(const ProductsState(isLoading: true)) {
    loadProducts();
  }

  final GetProductsPageUseCase _getProductsPage;
  int _requestId = 0;

  Future<void> loadProducts() => _fetchFirstPage('');

  Future<void> searchProducts(String query) => _fetchFirstPage(query);

  Future<void> loadMore() async {
    if (isClosed || state.isLoading || state.isLoadingMore || !state.hasMore) {
      return;
    }

    final requestId = ++_requestId;
    emit(state.copyWith(isLoadingMore: true, clearFailure: true));

    final result = await _getProductsPage.execute(
      GetProductsPageParams(
        query: state.query,
        pageIndex: state.pageIndex + 1,
      ),
    );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(state.copyWith(isLoadingMore: false, failure: failure)),
      (page) => emit(
        state.copyWith(
          products: [...state.products, ...page.items],
          totalCount: page.totalCount,
          pageIndex: page.pageIndex,
          isLoadingMore: false,
        ),
      ),
    );
  }

  Future<void> _fetchFirstPage(String query) async {
    if (isClosed) return;

    final requestId = ++_requestId;
    final queryChanged = query != state.query;
    emit(
      ProductsState(
        products: queryChanged ? const [] : state.products,
        query: query,
        totalCount: queryChanged ? 0 : state.totalCount,
        pageIndex: 0,
        isLoading: true,
      ),
    );

    final result = await _getProductsPage.execute(
      GetProductsPageParams(query: query, pageIndex: 0),
    );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(
        ProductsState(
          products: state.products,
          query: query,
          totalCount: state.totalCount,
          pageIndex: state.pageIndex,
          failure: failure,
        ),
      ),
      (page) => emit(
        ProductsState(
          products: page.items,
          query: query,
          totalCount: page.totalCount,
          pageIndex: page.pageIndex,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _requestId++;
    return super.close();
  }
}
