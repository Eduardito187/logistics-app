// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipment_balance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShipmentBalance _$ShipmentBalanceFromJson(Map<String, dynamic> json) =>
    ShipmentBalance(
      shipmentId: json['shipment_id'] as String,
      orderReference: json['order_reference'] as String,
      status: json['status'] as String,
      totalUnits: (json['total_units'] as num).toInt(),
      deliveredUnits: (json['delivered_units'] as num).toInt(),
      pendingUnits: (json['pending_units'] as num).toInt(),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => Lines5.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShipmentBalanceToJson(ShipmentBalance instance) =>
    <String, dynamic>{
      'shipment_id': instance.shipmentId,
      'order_reference': instance.orderReference,
      'status': instance.status,
      'total_units': instance.totalUnits,
      'delivered_units': instance.deliveredUnits,
      'pending_units': instance.pendingUnits,
      'lines': instance.lines,
    };
