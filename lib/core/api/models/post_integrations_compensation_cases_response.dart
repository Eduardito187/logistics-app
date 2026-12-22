// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'open_compensation_case_data.dart';

part 'post_integrations_compensation_cases_response.g.dart';

@JsonSerializable()
class PostIntegrationsCompensationCasesResponse {
  const PostIntegrationsCompensationCasesResponse({this.data});

  factory PostIntegrationsCompensationCasesResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostIntegrationsCompensationCasesResponseFromJson(json);

  final OpenCompensationCaseData? data;

  Map<String, Object?> toJson() =>
      _$PostIntegrationsCompensationCasesResponseToJson(this);
}
