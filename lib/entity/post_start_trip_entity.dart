import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostStartTripEntity extends ApiEmptyReturnedExecutor<PostStartTripRequest> {
  @override
  String get path => "api/v1/driver/trip/start";

  @override
  Future<Map<String, dynamic>> run(PostStartTripRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "lorry_id": request.lorryId,
        ...utils.strings.isNullOrEmpty(request.kelindanId)
            ? {}
            : {
                "kelindan_id": request.kelindanId,
              },
        ...utils.strings.isNullOrEmpty(request.driverId)
            ? {}
            : {
                "team_id": request.driverId,
              }
      },
    );
  }
}

class PostStartTripRequest {
  final String kelindanId;
  final String lorryId;
  final String driverId;

  PostStartTripRequest({required this.kelindanId, required this.lorryId, required this.driverId});
}
