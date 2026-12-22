// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'get_app_warehouse_ai_congestion_response.g.dart';

@JsonSerializable()
class GetAppWarehouseAiCongestionResponse {
  const GetAppWarehouseAiCongestionResponse({required this.data});

  factory GetAppWarehouseAiCongestionResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppWarehouseAiCongestionResponseFromJson(json);

  final dynamic data;

  Map<String, Object?> toJson() =>
      _$GetAppWarehouseAiCongestionResponseToJson(this);
}
