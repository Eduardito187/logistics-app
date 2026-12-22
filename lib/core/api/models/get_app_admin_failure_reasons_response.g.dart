// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_admin_failure_reasons_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppAdminFailureReasonsResponse _$GetAppAdminFailureReasonsResponseFromJson(
  Map<String, dynamic> json,
) => GetAppAdminFailureReasonsResponse(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => FailureReasonCatalogItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetAppAdminFailureReasonsResponseToJson(
  GetAppAdminFailureReasonsResponse instance,
) => <String, dynamic>{'data': instance.data};
