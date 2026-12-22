// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'warehouse_sku_location.g.dart';

/// Una ubicación física donde está un SKU, con la ruta legible y las coordenadas del bin (OLA VI). Las coordenadas son null hasta que se asigna la geometría espacial (F11.1).
@JsonSerializable()
class WarehouseSkuLocation {
  const WarehouseSkuLocation({
    required this.locationId,
    required this.nodeId,
    required this.code,
    required this.sku,
    required this.quantity,
    required this.zone,
    required this.aisle,
    required this.rack,
    required this.bin,
    required this.pathLabel,
    required this.posX,
    required this.posY,
    required this.posZ,
    required this.dimW,
    required this.dimD,
    required this.dimH,
  });

  factory WarehouseSkuLocation.fromJson(Map<String, Object?> json) =>
      _$WarehouseSkuLocationFromJson(json);

  @JsonKey(name: 'location_id')
  final String locationId;
  @JsonKey(name: 'node_id')
  final String nodeId;
  final String code;
  final String sku;
  final int quantity;
  final String zone;
  final String? aisle;
  final String? rack;
  final String? bin;
  @JsonKey(name: 'path_label')
  final String pathLabel;
  @JsonKey(name: 'pos_x')
  final double? posX;
  @JsonKey(name: 'pos_y')
  final double? posY;
  @JsonKey(name: 'pos_z')
  final double? posZ;
  @JsonKey(name: 'dim_w')
  final double? dimW;
  @JsonKey(name: 'dim_d')
  final double? dimD;
  @JsonKey(name: 'dim_h')
  final double? dimH;

  Map<String, Object?> toJson() => _$WarehouseSkuLocationToJson(this);
}
