// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_warehouse_cycle_count_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordWarehouseCycleCountData _$RecordWarehouseCycleCountDataFromJson(
  Map<String, dynamic> json,
) => RecordWarehouseCycleCountData(
  locationId: json['location_id'] as String?,
  sku: json['sku'] as String?,
  productLabel: json['product_label'] as String?,
  countedQuantity: (json['counted_quantity'] as num?)?.toInt(),
  countedBy: json['counted_by'] as String?,
);

Map<String, dynamic> _$RecordWarehouseCycleCountDataToJson(
  RecordWarehouseCycleCountData instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'sku': instance.sku,
  'product_label': instance.productLabel,
  'counted_quantity': instance.countedQuantity,
  'counted_by': instance.countedBy,
};
