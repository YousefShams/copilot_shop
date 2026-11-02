import 'package:ai_operator_app/modules/products/domain/models/product.dart';

/// One page of catalog results plus how many items match in total.
final class ProductsPageResult {
  const ProductsPageResult({
    required this.items,
    required this.totalCount,
    required this.pageIndex,
    required this.pageSize,
  });

  final List<Product> items;
  final int totalCount;
  final int pageIndex;
  final int pageSize;

  bool get hasMore => (pageIndex + 1) * pageSize < totalCount;

  @override
  String toString() {
    final buffer = StringBuffer()
      ..writeln(
        'Page ${pageIndex + 1}: ${items.length} of $totalCount products.',
      )
      ..writeln('hasMore: $hasMore');
    for (final product in items) {
      buffer.writeln(product);
    }
    return buffer.toString().trimRight();
  }
}
