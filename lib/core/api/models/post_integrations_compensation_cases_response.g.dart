// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_integrations_compensation_cases_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostIntegrationsCompensationCasesResponse
_$PostIntegrationsCompensationCasesResponseFromJson(
  Map<String, dynamic> json,
) => PostIntegrationsCompensationCasesResponse(
  data: json['data'] == null
      ? null
      : OpenCompensationCaseData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostIntegrationsCompensationCasesResponseToJson(
  PostIntegrationsCompensationCasesResponse instance,
) => <String, dynamic>{'data': instance.data};
