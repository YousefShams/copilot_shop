import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/core/domain/models/no_params.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';

class GetAllProductsUseCase
    implements AiExecutableAction<NoParams, List<Product>, ProductsFailure> {
  GetAllProductsUseCase(this._repository);

  final ProductsRepository _repository;

  @override
  Future<Either<ProductsFailure, List<Product>>> execute(NoParams input) {
    return _repository.getAllProducts();
  }
}
