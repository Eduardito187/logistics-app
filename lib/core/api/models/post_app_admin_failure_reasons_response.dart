// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'failure_reason_catalog_item.dart';

part 'post_app_admin_failure_reasons_response.g.dart';

@JsonSerializable()
class PostAppAdminFailureReasonsResponse {
  const PostAppAdminFailureReasonsResponse({this.data});

  factory PostAppAdminFailureReasonsResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppAdminFailureReasonsResponseFromJson(json);

  final FailureReasonCatalogItem? data;

  Map<String, Object?> toJson() =>
      _$PostAppAdminFailureReasonsResponseToJson(this);
}
