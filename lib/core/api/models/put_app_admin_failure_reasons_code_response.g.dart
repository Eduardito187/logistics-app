// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_app_admin_failure_reasons_code_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutAppAdminFailureReasonsCodeResponse
_$PutAppAdminFailureReasonsCodeResponseFromJson(Map<String, dynamic> json) =>
    PutAppAdminFailureReasonsCodeResponse(
      data: json['data'] == null
          ? null
          : FailureReasonCatalogItem.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PutAppAdminFailureReasonsCodeResponseToJson(
  PutAppAdminFailureReasonsCodeResponse instance,
) => <String, dynamic>{'data': instance.data};
