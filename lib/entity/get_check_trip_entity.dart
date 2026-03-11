import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetCheckTripEntity extends ApiDictReturnedExecutor<void, GetCheckTripResponse> {
  @override
  GetCheckTripResponse decodeResult(Map<String, dynamic> json) {
    return GetCheckTripResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/trip";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetCheckTripResponse {
  bool? status;
  TripResponse? trip;

  GetCheckTripResponse({this.status, this.trip});

  GetCheckTripResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    trip = json['trip'] != null ? new TripResponse.fromJson(json['trip']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.trip != null) {
      data['trip'] = this.trip!.toJson();
    }
    return data;
  }
}

class TripResponse {
  num? id;
  String? date;
  num? driverId;
  num? kelindanId;
  num? lorryId;
  num? teamId;
  num? cash;
  num? bankIn;
  num? type;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  TripResponse({this.id, this.date, this.driverId, this.kelindanId, this.lorryId, this.teamId, this.cash, this.bankIn, this.type, this.createdAt, this.updatedAt, this.deletedAt});

  TripResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    driverId = json['driver_id'];
    kelindanId = json['kelindan_id'];
    lorryId = json['lorry_id'];
    teamId = json['team_id'];
    cash = json['cash'];
    bankIn = json['bank_in'];
    type = json['type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['driver_id'] = this.driverId;
    data['kelindan_id'] = this.kelindanId;
    data['lorry_id'] = this.lorryId;
    data['team_id'] = this.teamId;
    data['cash'] = this.cash;
    data['bank_in'] = this.bankIn;
    data['type'] = this.type;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}
