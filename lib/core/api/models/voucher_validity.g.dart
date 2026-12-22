// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_validity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoucherValidity _$VoucherValidityFromJson(Map<String, dynamic> json) =>
    VoucherValidity(
      valid: json['valid'] as bool?,
      amountCents: (json['amount_cents'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      amountFormatted: json['amount_formatted'] as String?,
      expiresAt: json['expires_at'] as String?,
      status: json['status'] as String?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$VoucherValidityToJson(VoucherValidity instance) =>
    <String, dynamic>{
      'valid': instance.valid,
      'amount_cents': instance.amountCents,
      'currency': instance.currency,
      'amount_formatted': instance.amountFormatted,
      'expires_at': instance.expiresAt,
      'status': instance.status,
      'reason': instance.reason,
    };
