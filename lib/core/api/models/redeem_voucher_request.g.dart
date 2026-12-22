// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'redeem_voucher_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RedeemVoucherRequest _$RedeemVoucherRequestFromJson(
  Map<String, dynamic> json,
) => RedeemVoucherRequest(
  saleRef: json['sale_ref'] as String,
  amountUsedCents: (json['amount_used_cents'] as num).toInt(),
  channel: json['channel'] as String?,
  storeCode: json['store_code'] as String?,
  customerEmail: json['customer_email'] as String?,
);

Map<String, dynamic> _$RedeemVoucherRequestToJson(
  RedeemVoucherRequest instance,
) => <String, dynamic>{
  'sale_ref': instance.saleRef,
  'amount_used_cents': instance.amountUsedCents,
  'channel': instance.channel,
  'store_code': instance.storeCode,
  'customer_email': instance.customerEmail,
};
