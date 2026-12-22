// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_compensation_cases_case_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsCompensationCasesCaseIdResponse
_$GetIntegrationsCompensationCasesCaseIdResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsCompensationCasesCaseIdResponse(
  data: json['data'] == null
      ? null
      : CompensationCase.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetIntegrationsCompensationCasesCaseIdResponseToJson(
  GetIntegrationsCompensationCasesCaseIdResponse instance,
) => <String, dynamic>{'data': instance.data};
