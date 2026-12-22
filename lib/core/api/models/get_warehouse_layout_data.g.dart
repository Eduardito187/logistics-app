// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_warehouse_layout_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetWarehouseLayoutData _$GetWarehouseLayoutDataFromJson(
  Map<String, dynamic> json,
) => GetWarehouseLayoutData(
  nodeId: json['node_id'] as String?,
  envelope: json['envelope'],
  bins: json['bins'] as List<dynamic>?,
);

Map<String, dynamic> _$GetWarehouseLayoutDataToJson(
  GetWarehouseLayoutData instance,
) => <String, dynamic>{
  'node_id': instance.nodeId,
  'envelope': instance.envelope,
  'bins': instance.bins,
};
