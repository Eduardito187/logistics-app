// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_config_failure_reasons_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppConfigFailureReasonsResponse _$GetAppConfigFailureReasonsResponseFromJson(
  Map<String, dynamic> json,
) => GetAppConfigFailureReasonsResponse(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => FailureReasonCatalogItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetAppConfigFailureReasonsResponseToJson(
  GetAppConfigFailureReasonsResponse instance,
) => <String, dynamic>{'data': instance.data};
