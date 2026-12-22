// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'reserve_warehouse_pick_data.dart';

part 'post_app_warehouse_picks_response.g.dart';

@JsonSerializable()
class PostAppWarehousePicksResponse {
  const PostAppWarehousePicksResponse({this.data});

  factory PostAppWarehousePicksResponse.fromJson(Map<String, Object?> json) =>
      _$PostAppWarehousePicksResponseFromJson(json);

  final ReserveWarehousePickData? data;

  Map<String, Object?> toJson() => _$PostAppWarehousePicksResponseToJson(this);
}
