// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'confirm_warehouse_pick_data.dart';

part 'post_app_warehouse_picks_confirm_response.g.dart';

@JsonSerializable()
class PostAppWarehousePicksConfirmResponse {
  const PostAppWarehousePicksConfirmResponse({this.data});

  factory PostAppWarehousePicksConfirmResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppWarehousePicksConfirmResponseFromJson(json);

  final ConfirmWarehousePickData? data;

  Map<String, Object?> toJson() =>
      _$PostAppWarehousePicksConfirmResponseToJson(this);
}
