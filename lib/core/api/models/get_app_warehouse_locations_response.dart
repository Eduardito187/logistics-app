// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'warehouse_sku_location.dart';
import 'list_meta.dart';

part 'get_app_warehouse_locations_response.g.dart';

@JsonSerializable()
class GetAppWarehouseLocationsResponse {
  const GetAppWarehouseLocationsResponse({required this.data, this.meta});

  factory GetAppWarehouseLocationsResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppWarehouseLocationsResponseFromJson(json);

  final List<WarehouseSkuLocation> data;
  final ListMeta? meta;

  Map<String, Object?> toJson() =>
      _$GetAppWarehouseLocationsResponseToJson(this);
}
