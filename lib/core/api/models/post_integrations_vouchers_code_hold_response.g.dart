// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_integrations_vouchers_code_hold_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostIntegrationsVouchersCodeHoldResponse
_$PostIntegrationsVouchersCodeHoldResponseFromJson(Map<String, dynamic> json) =>
    PostIntegrationsVouchersCodeHoldResponse(
      data: json['data'] == null
          ? null
          : HoldVoucherData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PostIntegrationsVouchersCodeHoldResponseToJson(
  PostIntegrationsVouchersCodeHoldResponse instance,
) => <String, dynamic>{'data': instance.data};
