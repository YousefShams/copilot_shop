import 'package:ai_operator_app/modules/products/domain/models/product.dart';

class HardcodedProductsDataSource {
  const HardcodedProductsDataSource();

  Future<List<Product>> getProducts() async => _products;

  static const List<Product> _products = [
    Product(
      id: 'aurora-headphones',
      name: 'Aurora Wireless Headphones',
      description:
          'Comfortable over-ear headphones with clear sound and long battery life.',
      price: 129.99,
      currencyCode: 'USD',
      icon: ProductIcon.headphones,
    ),
    Product(
      id: 'nova-smartwatch',
      name: 'Nova Smartwatch',
      description:
          'A lightweight watch for everyday activity and quick notifications.',
      price: 89.50,
      currencyCode: 'USD',
      icon: ProductIcon.watch,
    ),
    Product(
      id: 'everyday-backpack',
      name: 'Everyday Backpack',
      description:
          'A durable backpack with a padded laptop pocket and room for daily essentials.',
      price: 54.00,
      currencyCode: 'USD',
      icon: ProductIcon.backpack,
    ),
    Product(
      id: 'instant-camera',
      name: 'Pocket Instant Camera',
      description:
          'A compact instant camera for sharing printed photos on the go.',
      price: 99.95,
      currencyCode: 'USD',
      icon: ProductIcon.camera,
    ),
    Product(
      id: 'desk-lamp',
      name: 'Arc Desk Lamp',
      description:
          'An adjustable desk lamp with a soft light for reading and work.',
      price: 39.00,
      currencyCode: 'USD',
      icon: ProductIcon.lamp,
    ),
    Product(
      id: 'mechanical-keyboard',
      name: 'Mechanical Keyboard',
      description:
          'A compact keyboard with tactile keys for a comfortable desktop setup.',
      price: 74.99,
      currencyCode: 'USD',
      icon: ProductIcon.keyboard,
    ),
    Product(
      id: 'pixel-phone',
      name: 'Pixel Phone',
      description:
          'A fast everyday smartphone with a bright display and all-day battery.',
      price: 699.00,
      currencyCode: 'USD',
      icon: ProductIcon.phone,
    ),
    Product(
      id: 'slate-tablet',
      name: 'Slate Tablet',
      description: 'A slim tablet for reading, video calls, and portable work.',
      price: 349.00,
      currencyCode: 'USD',
      icon: ProductIcon.tablet,
    ),
    Product(
      id: 'orbit-speaker',
      name: 'Orbit Bluetooth Speaker',
      description:
          'A portable wireless speaker with balanced sound for indoor and outdoor use.',
      price: 59.99,
      currencyCode: 'USD',
      icon: ProductIcon.speaker,
    ),
    Product(
      id: 'studio-monitor',
      name: 'Studio Monitor',
      description:
          'A clear 27-inch monitor for creative work and everyday computing.',
      price: 279.00,
      currencyCode: 'USD',
      icon: ProductIcon.monitor,
    ),
    Product(
      id: 'precision-mouse',
      name: 'Precision Wireless Mouse',
      description:
          'A comfortable wireless mouse with adjustable tracking for desk work.',
      price: 34.99,
      currencyCode: 'USD',
      icon: ProductIcon.mouse,
    ),
    Product(
      id: 'fast-charger',
      name: 'USB-C Fast Charger',
      description:
          'A compact wall charger for quickly powering phones and tablets.',
      price: 24.99,
      currencyCode: 'USD',
      icon: ProductIcon.charger,
    ),
    Product(
      id: 'ceramic-coffee-set',
      name: 'Ceramic Coffee Mug Set',
      description:
          'A pair of glazed ceramic mugs for coffee, tea, and warm drinks.',
      price: 28.00,
      currencyCode: 'USD',
      icon: ProductIcon.coffee,
    ),
    Product(
      id: 'trail-running-shoes',
      name: 'Trail Running Shoes',
      description:
          'Lightweight running shoes with a grippy sole for outdoor trails.',
      price: 94.00,
      currencyCode: 'USD',
      icon: ProductIcon.running,
    ),
    Product(
      id: 'classic-sunglasses',
      name: 'Classic Sunglasses',
      description:
          'Everyday sunglasses with a lightweight frame and polarized lenses.',
      price: 49.00,
      currencyCode: 'USD',
      icon: ProductIcon.sunglasses,
    ),
    Product(
      id: 'canvas-tote',
      name: 'Canvas Tote Bag',
      description:
          'A reusable canvas bag with sturdy handles for shopping and errands.',
      price: 22.00,
      currencyCode: 'USD',
      icon: ProductIcon.toteBag,
    ),
    Product(
      id: 'leather-wallet',
      name: 'Everyday Leather Wallet',
      description:
          'A slim wallet with card slots and a separate space for bills.',
      price: 42.00,
      currencyCode: 'USD',
      icon: ProductIcon.wallet,
    ),
    Product(
      id: 'hardcover-journal',
      name: 'Hardcover Journal',
      description:
          'A durable lined notebook for notes, lists, and everyday writing.',
      price: 16.50,
      currencyCode: 'USD',
      icon: ProductIcon.journal,
    ),
    Product(
      id: 'streaming-stick',
      name: 'Streaming TV Stick',
      description:
          'A small media streamer for watching apps on a compatible television.',
      price: 39.99,
      currencyCode: 'USD',
      icon: ProductIcon.streaming,
    ),
    Product(
      id: 'mesh-router',
      name: 'Home Wi-Fi Router',
      description:
          'A dual-band router designed to keep connected devices online at home.',
      price: 119.00,
      currencyCode: 'USD',
      icon: ProductIcon.router,
    ),
    Product(
      id: 'wireless-controller',
      name: 'Wireless Game Controller',
      description:
          'A rechargeable controller for casual gaming on supported devices.',
      price: 64.99,
      currencyCode: 'USD',
      icon: ProductIcon.gameController,
    ),
    Product(
      id: 'yoga-mat',
      name: 'Everyday Yoga Mat',
      description:
          'A cushioned exercise mat for stretching, yoga, and home workouts.',
      price: 32.00,
      currencyCode: 'USD',
      icon: ProductIcon.yoga,
    ),
    Product(
      id: 'steel-water-bottle',
      name: 'Stainless Water Bottle',
      description:
          'An insulated reusable bottle that keeps drinks cold while traveling.',
      price: 26.00,
      currencyCode: 'USD',
      icon: ProductIcon.waterBottle,
    ),
    Product(
      id: 'ceramic-planter',
      name: 'Ceramic Plant Pot',
      description:
          'A simple indoor planter with a drainage tray for small houseplants.',
      price: 19.00,
      currencyCode: 'USD',
      icon: ProductIcon.planter,
    ),
    Product(
      id: 'woven-throw',
      name: 'Woven Throw Blanket',
      description:
          'A soft woven blanket for a sofa, reading chair, or guest room.',
      price: 58.00,
      currencyCode: 'USD',
      icon: ProductIcon.blanket,
    ),
    Product(
      id: 'travel-umbrella',
      name: 'Travel Umbrella',
      description:
          'A compact folding umbrella that fits easily in a daily bag.',
      price: 21.00,
      currencyCode: 'USD',
      icon: ProductIcon.umbrella,
    ),
    Product(
      id: 'desk-organizer',
      name: 'Wood Desk Organizer',
      description:
          'A compact organizer with sections for pens, notes, and small accessories.',
      price: 31.00,
      currencyCode: 'USD',
      icon: ProductIcon.organizer,
    ),
    Product(
      id: 'pocket-power-bank',
      name: 'Pocket Power Bank',
      description:
          'A portable battery pack for charging devices while away from an outlet.',
      price: 44.00,
      currencyCode: 'USD',
      icon: ProductIcon.powerBank,
    ),
    Product(
      id: 'sunrise-alarm-clock',
      name: 'Sunrise Alarm Clock',
      description:
          'A bedside clock with a gentle light and a simple wake-up alarm.',
      price: 52.00,
      currencyCode: 'USD',
      icon: ProductIcon.alarmClock,
    ),
    Product(
      id: 'city-bicycle',
      name: 'City Bicycle',
      description:
          'A comfortable commuter bicycle for neighborhood rides and daily trips.',
      price: 429.00,
      currencyCode: 'USD',
      icon: ProductIcon.bicycle,
    ),
  ];
}
