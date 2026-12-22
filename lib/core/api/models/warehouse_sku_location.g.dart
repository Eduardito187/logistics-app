// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_sku_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WarehouseSkuLocation _$WarehouseSkuLocationFromJson(
  Map<String, dynamic> json,
) => WarehouseSkuLocation(
  locationId: json['location_id'] as String,
  nodeId: json['node_id'] as String,
  code: json['code'] as String,
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num).toInt(),
  zone: json['zone'] as String,
  aisle: json['aisle'] as String?,
  rack: json['rack'] as String?,
  bin: json['bin'] as String?,
  pathLabel: json['path_label'] as String,
  posX: (json['pos_x'] as num?)?.toDouble(),
  posY: (json['pos_y'] as num?)?.toDouble(),
  posZ: (json['pos_z'] as num?)?.toDouble(),
  dimW: (json['dim_w'] as num?)?.toDouble(),
  dimD: (json['dim_d'] as num?)?.toDouble(),
  dimH: (json['dim_h'] as num?)?.toDouble(),
);

Map<String, dynamic> _$WarehouseSkuLocationToJson(
  WarehouseSkuLocation instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'node_id': instance.nodeId,
  'code': instance.code,
  'sku': instance.sku,
  'quantity': instance.quantity,
  'zone': instance.zone,
  'aisle': instance.aisle,
  'rack': instance.rack,
  'bin': instance.bin,
  'path_label': instance.pathLabel,
  'pos_x': instance.posX,
  'pos_y': instance.posY,
  'pos_z': instance.posZ,
  'dim_w': instance.dimW,
  'dim_d': instance.dimD,
  'dim_h': instance.dimH,
};
