enum ProductIcon {
  headphones,
  watch,
  backpack,
  camera,
  lamp,
  keyboard,
  phone,
  tablet,
  speaker,
  monitor,
  mouse,
  charger,
  coffee,
  running,
  sunglasses,
  toteBag,
  wallet,
  journal,
  streaming,
  router,
  gameController,
  yoga,
  waterBottle,
  planter,
  blanket,
  umbrella,
  organizer,
  powerBank,
  alarmClock,
  bicycle,
}

final class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.currencyCode,
    required this.icon,
    this.similarKeywords = const [],
  });

  final String id;
  final String name;
  final String description;
  final double price;
  final String currencyCode;
  final ProductIcon icon;
  final List<String> similarKeywords;

  String get priceLabel => '\$${price.toStringAsFixed(2)} $currencyCode';

  @override
  String toString() => '$id: $name, $priceLabel. $description';
}
