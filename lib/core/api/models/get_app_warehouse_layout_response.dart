// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'get_warehouse_layout_data.dart';

part 'get_app_warehouse_layout_response.g.dart';

@JsonSerializable()
class GetAppWarehouseLayoutResponse {
  const GetAppWarehouseLayoutResponse({required this.data});

  factory GetAppWarehouseLayoutResponse.fromJson(Map<String, Object?> json) =>
      _$GetAppWarehouseLayoutResponseFromJson(json);

  final GetWarehouseLayoutData data;

  Map<String, Object?> toJson() => _$GetAppWarehouseLayoutResponseToJson(this);
}
