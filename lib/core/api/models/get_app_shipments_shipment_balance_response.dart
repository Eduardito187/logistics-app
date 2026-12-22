// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'shipment_balance.dart';

part 'get_app_shipments_shipment_balance_response.g.dart';

@JsonSerializable()
class GetAppShipmentsShipmentBalanceResponse {
  const GetAppShipmentsShipmentBalanceResponse({this.data});

  factory GetAppShipmentsShipmentBalanceResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppShipmentsShipmentBalanceResponseFromJson(json);

  final ShipmentBalance? data;

  Map<String, Object?> toJson() =>
      _$GetAppShipmentsShipmentBalanceResponseToJson(this);
}
