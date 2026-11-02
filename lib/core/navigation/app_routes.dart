class AppRoutes {
  static const home = '/home';
  static const products = '/products';
  static const productDetailsParameter = 'productId';
  static const productDetails = '$products/:$productDetailsParameter';

  static String productDetailsPath(String productId) {
    return '$products/${Uri.encodeComponent(productId)}';
  }

  static const settings = '/settings';
  static const profile = '/profile';
  static const agent = '/agent';
}
