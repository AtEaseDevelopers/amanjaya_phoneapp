import 'package:flutter/material.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/presentation%20/widget/detergent_icon.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';

class Inventory {
  final String id;
  final String name;
  final Decimal price;
  final Decimal unit;
  final InventoryType type;

  Decimal get totalPrice {
    return Decimal.value(price.amount * unit.amount);
  }

  Inventory({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.type,
  });

  Inventory copyWith({Decimal? unit}) {
    return Inventory(
      id: id,
      name: name,
      price: price,
      unit: unit ?? this.unit,
      type: type,
    );
  }
}

class InventoryQty {
  final int selectedQty;
  final int giftQty;

  int get total => selectedQty + giftQty;

  InventoryQty({required this.selectedQty, required this.giftQty});

  @override
  String toString() {
    return total.toString();
  }
}

class CampaignInventory {
  final String productId;
  final int achieveQty;
  final String freeProductId;
  final int freeProductQty;
  final String productName;
  final String freeProductName;

  CampaignInventory({required this.productId, required this.achieveQty, required this.productName, required this.freeProductId, required this.freeProductQty, required this.freeProductName});
}

class FocInventory {
  final Inventory inventory;
  final bool isFoc;

  FocInventory({required this.inventory, required this.isFoc});
}

enum InventoryType { ice, detergent, unknown }

extension InventoryTypeExtension on InventoryType {
  static InventoryType parse(num? value) {
    if (value == 1) {
      return InventoryType.ice;
    } else if (value == 2) {
      return InventoryType.detergent;
    }
    return InventoryType.unknown;
  }

  String get name {
    switch (this) {
      case InventoryType.ice:
        return "Ice";
      case InventoryType.detergent:
        return "Detergent";
      case InventoryType.unknown:
        return "Ice";
    }
  }

  String get imgPath {
    switch (this) {
      case InventoryType.ice:
        return "assets/images/ice-cube.png";
      case InventoryType.detergent:
        return "assets/images/detergent.png";
      case InventoryType.unknown:
        return "assets/images/ice-cube.png";
    }
  }

  Widget get logo {
    switch (this) {
      case InventoryType.ice:
        return IceCubeIcon();
      case InventoryType.detergent:
        return DetergentIcon();
      case InventoryType.unknown:
        return IceCubeIcon();
    }
  }
}
