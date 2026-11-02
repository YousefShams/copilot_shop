class AppRoutes {
  static const home = '/home';
  static const products = '/products';
  static const productDetailsParameter = 'productId';
  static const productDetails = '$products/:$productDetailsParameter';
  static const settings = '/settings';
  static const profile = '/profile';
  static const agent = '/agent';

  /// Bottom-nav tab paths, in branch order. Keep in sync with `app_router.dart`.
  static const tabs = [home, profile, settings, products];
}
