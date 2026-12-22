// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lines4.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Lines4 _$Lines4FromJson(Map<String, dynamic> json) => Lines4(
  unitId: json['unit_id'] as String?,
  sku: json['sku'] as String?,
  productName: json['product_name'] as String?,
  productLabel: json['product_label'] as String?,
  locationId: json['location_id'] as String?,
  locationCode: json['location_code'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
  picked: json['picked'] as bool?,
  pickedAt: json['picked_at'] == null
      ? null
      : DateTime.parse(json['picked_at'] as String),
  delivered: json['delivered'] as bool?,
);

Map<String, dynamic> _$Lines4ToJson(Lines4 instance) => <String, dynamic>{
  'unit_id': instance.unitId,
  'sku': instance.sku,
  'product_name': instance.productName,
  'product_label': instance.productLabel,
  'location_id': instance.locationId,
  'location_code': instance.locationCode,
  'quantity': instance.quantity,
  'picked': instance.picked,
  'picked_at': instance.pickedAt?.toIso8601String(),
  'delivered': instance.delivered,
};
