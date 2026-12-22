// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_integrations_vouchers_code_release_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostIntegrationsVouchersCodeReleaseResponse
_$PostIntegrationsVouchersCodeReleaseResponseFromJson(
  Map<String, dynamic> json,
) => PostIntegrationsVouchersCodeReleaseResponse(
  data: json['data'] == null
      ? null
      : ReleaseVoucherHoldData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostIntegrationsVouchersCodeReleaseResponseToJson(
  PostIntegrationsVouchersCodeReleaseResponse instance,
) => <String, dynamic>{'data': instance.data};
