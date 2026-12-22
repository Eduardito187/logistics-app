// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'lines5.dart';

part 'shipment_balance.g.dart';

/// Saldo entregado vs pendiente por SKU de un envio (OLA 4.5).
@JsonSerializable()
class ShipmentBalance {
  const ShipmentBalance({
    required this.shipmentId,
    required this.orderReference,
    required this.status,
    required this.totalUnits,
    required this.deliveredUnits,
    required this.pendingUnits,
    required this.lines,
  });

  factory ShipmentBalance.fromJson(Map<String, Object?> json) =>
      _$ShipmentBalanceFromJson(json);

  @JsonKey(name: 'shipment_id')
  final String shipmentId;
  @JsonKey(name: 'order_reference')
  final String orderReference;
  final String status;
  @JsonKey(name: 'total_units')
  final int totalUnits;
  @JsonKey(name: 'delivered_units')
  final int deliveredUnits;
  @JsonKey(name: 'pending_units')
  final int pendingUnits;
  final List<Lines5> lines;

  Map<String, Object?> toJson() => _$ShipmentBalanceToJson(this);
}
