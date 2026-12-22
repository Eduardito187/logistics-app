// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'record_warehouse_cycle_count_data.dart';

part 'post_app_warehouse_cycle_count_response.g.dart';

@JsonSerializable()
class PostAppWarehouseCycleCountResponse {
  const PostAppWarehouseCycleCountResponse({this.data});

  factory PostAppWarehouseCycleCountResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppWarehouseCycleCountResponseFromJson(json);

  final RecordWarehouseCycleCountData? data;

  Map<String, Object?> toJson() =>
      _$PostAppWarehouseCycleCountResponseToJson(this);
}
