import 'package:flutter_app_copilot/flutter_app_copilot.dart';
import 'package:ai_operator_app/modules/products/domain/failures/products_failure.dart';
import 'package:ai_operator_app/modules/products/domain/models/get_products_page_params.dart';
import 'package:ai_operator_app/modules/products/domain/models/products_page_result.dart';
import 'package:ai_operator_app/modules/products/domain/repositories/products_repository.dart';

class GetProductsPageUseCase
    implements
        AiExecutableAction<
          GetProductsPageParams,
          ProductsPageResult,
          ProductsFailure
        > {
  GetProductsPageUseCase(this._repository);

  final ProductsRepository _repository;

  @override
  Future<Either<ProductsFailure, ProductsPageResult>> execute(
    GetProductsPageParams input,
  ) {
    return _repository.getProductsPage(
      query: input.query,
      pageIndex: input.pageIndex,
      pageSize: input.pageSize,
    );
  }
}
