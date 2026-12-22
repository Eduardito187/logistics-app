// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_app_admin_failure_reasons_code_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteAppAdminFailureReasonsCodeResponse
_$DeleteAppAdminFailureReasonsCodeResponseFromJson(Map<String, dynamic> json) =>
    DeleteAppAdminFailureReasonsCodeResponse(
      data: json['data'] == null
          ? null
          : FailureReasonCatalogItem.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$DeleteAppAdminFailureReasonsCodeResponseToJson(
  DeleteAppAdminFailureReasonsCodeResponse instance,
) => <String, dynamic>{'data': instance.data};
