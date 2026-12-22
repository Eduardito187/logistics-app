// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'record_customer_pickup_data.dart';

part 'post_app_shipments_shipment_customer_pickup_response.g.dart';

@JsonSerializable()
class PostAppShipmentsShipmentCustomerPickupResponse {
  const PostAppShipmentsShipmentCustomerPickupResponse({this.data});

  factory PostAppShipmentsShipmentCustomerPickupResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppShipmentsShipmentCustomerPickupResponseFromJson(json);

  final RecordCustomerPickupData? data;

  Map<String, Object?> toJson() =>
      _$PostAppShipmentsShipmentCustomerPickupResponseToJson(this);
}
