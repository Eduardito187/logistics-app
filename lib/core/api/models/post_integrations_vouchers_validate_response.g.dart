// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_integrations_vouchers_validate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostIntegrationsVouchersValidateResponse
_$PostIntegrationsVouchersValidateResponseFromJson(Map<String, dynamic> json) =>
    PostIntegrationsVouchersValidateResponse(
      data: json['data'] == null
          ? null
          : VoucherValidity.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PostIntegrationsVouchersValidateResponseToJson(
  PostIntegrationsVouchersValidateResponse instance,
) => <String, dynamic>{'data': instance.data};
