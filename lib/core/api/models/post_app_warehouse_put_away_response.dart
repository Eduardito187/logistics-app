// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'put_away_scanned_stock_data.dart';

part 'post_app_warehouse_put_away_response.g.dart';

@JsonSerializable()
class PostAppWarehousePutAwayResponse {
  const PostAppWarehousePutAwayResponse({this.data});

  factory PostAppWarehousePutAwayResponse.fromJson(Map<String, Object?> json) =>
      _$PostAppWarehousePutAwayResponseFromJson(json);

  final PutAwayScannedStockData? data;

  Map<String, Object?> toJson() =>
      _$PostAppWarehousePutAwayResponseToJson(this);
}
