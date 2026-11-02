import 'package:ai_operator_app/modules/products/domain/models/product.dart';
import 'package:flutter/material.dart';

extension ProductIconData on ProductIcon {
  IconData get iconData => switch (this) {
    ProductIcon.headphones => Icons.headphones_outlined,
    ProductIcon.watch => Icons.watch_outlined,
    ProductIcon.backpack => Icons.backpack_outlined,
    ProductIcon.camera => Icons.camera_alt_outlined,
    ProductIcon.lamp => Icons.light_outlined,
    ProductIcon.keyboard => Icons.keyboard_outlined,
    ProductIcon.phone => Icons.phone_android,
    ProductIcon.tablet => Icons.tablet_android,
    ProductIcon.speaker => Icons.speaker,
    ProductIcon.monitor => Icons.monitor,
    ProductIcon.mouse => Icons.mouse,
    ProductIcon.charger => Icons.power,
    ProductIcon.coffee => Icons.coffee,
    ProductIcon.running => Icons.directions_run,
    ProductIcon.sunglasses => Icons.visibility_outlined,
    ProductIcon.toteBag => Icons.shopping_bag_outlined,
    ProductIcon.wallet => Icons.account_balance_wallet_outlined,
    ProductIcon.journal => Icons.menu_book_outlined,
    ProductIcon.streaming => Icons.cast_outlined,
    ProductIcon.router => Icons.router_outlined,
    ProductIcon.gameController => Icons.sports_esports_outlined,
    ProductIcon.yoga => Icons.self_improvement_outlined,
    ProductIcon.waterBottle => Icons.water_drop_outlined,
    ProductIcon.planter => Icons.local_florist_outlined,
    ProductIcon.blanket => Icons.bed_outlined,
    ProductIcon.umbrella => Icons.umbrella_outlined,
    ProductIcon.organizer => Icons.inventory_2_outlined,
    ProductIcon.powerBank => Icons.battery_charging_full,
    ProductIcon.alarmClock => Icons.access_time_outlined,
    ProductIcon.bicycle => Icons.directions_bike,
  };
}
