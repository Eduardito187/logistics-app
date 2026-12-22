// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'failure_reason_catalog_item.dart';

part 'delete_app_admin_failure_reasons_code_response.g.dart';

@JsonSerializable()
class DeleteAppAdminFailureReasonsCodeResponse {
  const DeleteAppAdminFailureReasonsCodeResponse({this.data});

  factory DeleteAppAdminFailureReasonsCodeResponse.fromJson(
    Map<String, Object?> json,
  ) => _$DeleteAppAdminFailureReasonsCodeResponseFromJson(json);

  final FailureReasonCatalogItem? data;

  Map<String, Object?> toJson() =>
      _$DeleteAppAdminFailureReasonsCodeResponseToJson(this);
}
