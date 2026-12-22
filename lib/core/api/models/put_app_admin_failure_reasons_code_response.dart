// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'failure_reason_catalog_item.dart';

part 'put_app_admin_failure_reasons_code_response.g.dart';

@JsonSerializable()
class PutAppAdminFailureReasonsCodeResponse {
  const PutAppAdminFailureReasonsCodeResponse({this.data});

  factory PutAppAdminFailureReasonsCodeResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PutAppAdminFailureReasonsCodeResponseFromJson(json);

  final FailureReasonCatalogItem? data;

  Map<String, Object?> toJson() =>
      _$PutAppAdminFailureReasonsCodeResponseToJson(this);
}
