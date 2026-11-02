import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/get_product_details_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';

class GetProductDetailsUseCase
    implements
        AiExecutableAction<GetProductDetailsParams, Product, ProductsFailure> {
  GetProductDetailsUseCase(this._repository);

  final ProductsRepository _repository;

  @override
  Future<Either<ProductsFailure, Product>> execute(
    GetProductDetailsParams input,
  ) {
    return _repository.getProductDetails(input.productId);
  }
}
