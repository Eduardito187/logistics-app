// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_business_account_balance_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBusinessAccountBalanceData _$GetBusinessAccountBalanceDataFromJson(
  Map<String, dynamic> json,
) => GetBusinessAccountBalanceData(
  businessAccountId: json['business_account_id'] as String?,
  totalUnits: (json['total_units'] as num?)?.toInt(),
  deliveredUnits: (json['delivered_units'] as num?)?.toInt(),
  pendingUnits: (json['pending_units'] as num?)?.toInt(),
  shipmentCount: (json['shipment_count'] as num?)?.toInt(),
  shipments: (json['shipments'] as List<dynamic>?)
      ?.map((e) => ShipmentBalance.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetBusinessAccountBalanceDataToJson(
  GetBusinessAccountBalanceData instance,
) => <String, dynamic>{
  'business_account_id': instance.businessAccountId,
  'total_units': instance.totalUnits,
  'delivered_units': instance.deliveredUnits,
  'pending_units': instance.pendingUnits,
  'shipment_count': instance.shipmentCount,
  'shipments': instance.shipments,
};
