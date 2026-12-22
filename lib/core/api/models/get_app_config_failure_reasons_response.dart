// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'failure_reason_catalog_item.dart';

part 'get_app_config_failure_reasons_response.g.dart';

@JsonSerializable()
class GetAppConfigFailureReasonsResponse {
  const GetAppConfigFailureReasonsResponse({this.data});

  factory GetAppConfigFailureReasonsResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppConfigFailureReasonsResponseFromJson(json);

  final List<FailureReasonCatalogItem>? data;

  Map<String, Object?> toJson() =>
      _$GetAppConfigFailureReasonsResponseToJson(this);
}
