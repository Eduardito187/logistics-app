// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_integrations_vouchers_code_redeem_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostIntegrationsVouchersCodeRedeemResponse
_$PostIntegrationsVouchersCodeRedeemResponseFromJson(
  Map<String, dynamic> json,
) => PostIntegrationsVouchersCodeRedeemResponse(
  data: json['data'] == null
      ? null
      : RedeemVoucherData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostIntegrationsVouchersCodeRedeemResponseToJson(
  PostIntegrationsVouchersCodeRedeemResponse instance,
) => <String, dynamic>{'data': instance.data};
