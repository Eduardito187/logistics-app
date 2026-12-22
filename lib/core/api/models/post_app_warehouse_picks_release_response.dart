// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'release_warehouse_pick_data.dart';

part 'post_app_warehouse_picks_release_response.g.dart';

@JsonSerializable()
class PostAppWarehousePicksReleaseResponse {
  const PostAppWarehousePicksReleaseResponse({this.data});

  factory PostAppWarehousePicksReleaseResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppWarehousePicksReleaseResponseFromJson(json);

  final ReleaseWarehousePickData? data;

  Map<String, Object?> toJson() =>
      _$PostAppWarehousePicksReleaseResponseToJson(this);
}
