import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/status.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/price.dart';

class TripList {
  final List<Trip> trips;

  double get progress {
    int jobCompleted = trips.where((e) => e.status == TripStatus.completed).length;
    int totalJob = trips.length;
    return jobCompleted / totalJob;
  }

  TripList({required this.trips});
}

class Trip {
  final String id;
  final Company company;
  final bool isTransfer;
  final TripStatus status;
  final List<InventoryPrice> inventoryPrice;
  final List<CampaignInventory>? campaignInventory;
  final List<SpecialOffer>? specialOffers;

  Trip({
    required this.id,
    required this.company,
    required this.isTransfer,
    required this.status,
    required this.inventoryPrice,
    required this.campaignInventory,
    required this.specialOffers,
  });

  Trip copyWith({TripStatus? status}) {
    return Trip(
      id: id,
      company: company,
      isTransfer: isTransfer,
      status: status ?? this.status,
      inventoryPrice: inventoryPrice,
      campaignInventory: campaignInventory,
      specialOffers: specialOffers,
    );
  }
}

class SpecialOffer {
  final int target;
  final int achieved;
  final Decimal newPrice;
  final String productId;
  final String productName;

  int get balance => target - achieved;

  double get progress => achieved / target;

  SpecialOffer({
    required this.target,
    required this.achieved,
    required this.newPrice,
    required this.productId,
    required this.productName,
  });
}
