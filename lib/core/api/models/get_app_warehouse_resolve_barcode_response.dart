// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'resolve_warehouse_barcode_data.dart';

part 'get_app_warehouse_resolve_barcode_response.g.dart';

@JsonSerializable()
class GetAppWarehouseResolveBarcodeResponse {
  const GetAppWarehouseResolveBarcodeResponse({required this.data});

  factory GetAppWarehouseResolveBarcodeResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppWarehouseResolveBarcodeResponseFromJson(json);

  final ResolveWarehouseBarcodeData data;

  Map<String, Object?> toJson() =>
      _$GetAppWarehouseResolveBarcodeResponseToJson(this);
}
