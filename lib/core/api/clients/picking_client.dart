// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/app_picking_shipment_id_confirm_request_body.dart';
import '../models/get_app_picking_shipment_id_response.dart';
import '../models/post_app_picking_shipment_id_confirm_response.dart';
import '../models/post_app_picking_shipment_id_response.dart';

part 'picking_client.g.dart';

@RestApi()
abstract class PickingClient {
  factory PickingClient(Dio dio, {String? baseUrl}) = _PickingClient;

  /// Assemble picking worklist (idempotent)
  @POST('/app/picking/{shipmentId}')
  Future<PostAppPickingShipmentIdResponse> assemblePickWorklist({
    @Path('shipmentId') required String shipmentId,
  });

  /// Get picking worklist
  @GET('/app/picking/{shipmentId}')
  Future<GetAppPickingShipmentIdResponse> getPickWorklist({
    @Path('shipmentId') required String shipmentId,
  });

  /// Confirm a pick by bulto label or product barcode
  @POST('/app/picking/{shipmentId}/confirm')
  Future<PostAppPickingShipmentIdConfirmResponse> confirmPick({
    @Path('shipmentId') required String shipmentId,
    @Body() AppPickingShipmentIdConfirmRequestBody? body,
  });
}
