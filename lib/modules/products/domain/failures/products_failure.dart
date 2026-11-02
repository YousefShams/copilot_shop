class ProductsFailure extends Error {
  ProductsFailure(this.message, [this.cause, this.stackTrace]);

  final String message;
  final Object? cause;
  @override
  final StackTrace? stackTrace;

  @override
  String toString() => 'ProductsFailure: $message';
}

final class ProductNotFoundFailure extends ProductsFailure {
  ProductNotFoundFailure(String productId)
    : super('Product not found: $productId');
}
