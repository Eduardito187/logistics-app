// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'compensation_case.dart';

part 'get_integrations_compensation_cases_case_id_response.g.dart';

@JsonSerializable()
class GetIntegrationsCompensationCasesCaseIdResponse {
  const GetIntegrationsCompensationCasesCaseIdResponse({this.data});

  factory GetIntegrationsCompensationCasesCaseIdResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsCompensationCasesCaseIdResponseFromJson(json);

  final CompensationCase? data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsCompensationCasesCaseIdResponseToJson(this);
}
