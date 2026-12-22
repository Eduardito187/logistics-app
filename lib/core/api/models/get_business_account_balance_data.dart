// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'shipment_balance.dart';

part 'get_business_account_balance_data.g.dart';

@JsonSerializable()
class GetBusinessAccountBalanceData {
  const GetBusinessAccountBalanceData({
    this.businessAccountId,
    this.totalUnits,
    this.deliveredUnits,
    this.pendingUnits,
    this.shipmentCount,
    this.shipments,
  });

  factory GetBusinessAccountBalanceData.fromJson(Map<String, Object?> json) =>
      _$GetBusinessAccountBalanceDataFromJson(json);

  @JsonKey(name: 'business_account_id')
  final String? businessAccountId;
  @JsonKey(name: 'total_units')
  final int? totalUnits;
  @JsonKey(name: 'delivered_units')
  final int? deliveredUnits;
  @JsonKey(name: 'pending_units')
  final int? pendingUnits;
  @JsonKey(name: 'shipment_count')
  final int? shipmentCount;
  final List<ShipmentBalance>? shipments;

  Map<String, Object?> toJson() => _$GetBusinessAccountBalanceDataToJson(this);
}
