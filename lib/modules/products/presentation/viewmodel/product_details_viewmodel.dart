import 'package:ai_operator_app/modules/products/domain/models/get_product_details_params.dart';
import 'package:ai_operator_app/modules/products/domain/usecases/get_product_details_usecase.dart';
import 'package:ai_operator_app/modules/products/presentation/viewmodel/product_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsViewModel extends Cubit<ProductDetailsState> {
  ProductDetailsViewModel({
    required GetProductDetailsUseCase getProductDetails,
    required String productId,
  }) : _getProductDetails = getProductDetails,
       super(const ProductDetailsState(isLoading: true)) {
    loadProduct(productId);
  }

  final GetProductDetailsUseCase _getProductDetails;

  Future<void> loadProduct(String productId) async {
    if (isClosed) return;
    emit(const ProductDetailsState(isLoading: true));
    final result = await _getProductDetails.execute(
      GetProductDetailsParams(productId: productId),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(ProductDetailsState(failure: failure)),
      (product) => emit(ProductDetailsState(product: product)),
    );
  }
}
