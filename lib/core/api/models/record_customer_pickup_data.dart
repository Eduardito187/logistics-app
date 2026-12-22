// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'shipment_balance.dart';

part 'record_customer_pickup_data.g.dart';

@JsonSerializable()
class RecordCustomerPickupData {
  const RecordCustomerPickupData({
    required this.shipmentId,
    required this.status,
    required this.balance,
  });

  factory RecordCustomerPickupData.fromJson(Map<String, Object?> json) =>
      _$RecordCustomerPickupDataFromJson(json);

  @JsonKey(name: 'shipment_id')
  final String shipmentId;
  final String status;
  final ShipmentBalance? balance;

  Map<String, Object?> toJson() => _$RecordCustomerPickupDataToJson(this);
}
