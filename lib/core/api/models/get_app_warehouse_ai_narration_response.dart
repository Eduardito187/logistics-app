// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'get_app_warehouse_ai_narration_response.g.dart';

@JsonSerializable()
class GetAppWarehouseAiNarrationResponse {
  const GetAppWarehouseAiNarrationResponse({required this.data});

  factory GetAppWarehouseAiNarrationResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppWarehouseAiNarrationResponseFromJson(json);

  final dynamic data;

  Map<String, Object?> toJson() =>
      _$GetAppWarehouseAiNarrationResponseToJson(this);
}
