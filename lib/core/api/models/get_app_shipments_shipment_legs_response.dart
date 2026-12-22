// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'shipment_itinerary_leg.dart';
import 'meta.dart';

part 'get_app_shipments_shipment_legs_response.g.dart';

@JsonSerializable()
class GetAppShipmentsShipmentLegsResponse {
  const GetAppShipmentsShipmentLegsResponse({
    required this.data,
    required this.meta,
  });

  factory GetAppShipmentsShipmentLegsResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppShipmentsShipmentLegsResponseFromJson(json);

  final List<ShipmentItineraryLeg> data;
  final Meta meta;

  Map<String, Object?> toJson() =>
      _$GetAppShipmentsShipmentLegsResponseToJson(this);
}
