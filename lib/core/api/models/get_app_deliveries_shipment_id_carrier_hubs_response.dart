// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'carrier_handoff_hub.dart';
import 'list_meta.dart';

part 'get_app_deliveries_shipment_id_carrier_hubs_response.g.dart';

@JsonSerializable()
class GetAppDeliveriesShipmentIdCarrierHubsResponse {
  const GetAppDeliveriesShipmentIdCarrierHubsResponse({
    required this.data,
    this.meta,
  });

  factory GetAppDeliveriesShipmentIdCarrierHubsResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppDeliveriesShipmentIdCarrierHubsResponseFromJson(json);

  final List<CarrierHandoffHub> data;
  final ListMeta? meta;

  Map<String, Object?> toJson() =>
      _$GetAppDeliveriesShipmentIdCarrierHubsResponseToJson(this);
}
