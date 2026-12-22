// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_admin_failure_reasons_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppAdminFailureReasonsResponse _$PostAppAdminFailureReasonsResponseFromJson(
  Map<String, dynamic> json,
) => PostAppAdminFailureReasonsResponse(
  data: json['data'] == null
      ? null
      : FailureReasonCatalogItem.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostAppAdminFailureReasonsResponseToJson(
  PostAppAdminFailureReasonsResponse instance,
) => <String, dynamic>{'data': instance.data};
