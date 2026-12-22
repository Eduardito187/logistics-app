// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'carrier_trip_state.dart';

part 'post_app_carriers_trips_trip_id_shipments_shipment_id_delivery_response.g.dart';

@JsonSerializable()
class PostAppCarriersTripsTripIdShipmentsShipmentIdDeliveryResponse {
  const PostAppCarriersTripsTripIdShipmentsShipmentIdDeliveryResponse({
    required this.data,
  });

  factory PostAppCarriersTripsTripIdShipmentsShipmentIdDeliveryResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppCarriersTripsTripIdShipmentsShipmentIdDeliveryResponseFromJson(
    json,
  );

  final CarrierTripState data;

  Map<String, Object?> toJson() =>
      _$PostAppCarriersTripsTripIdShipmentsShipmentIdDeliveryResponseToJson(
        this,
      );
}
