// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'redeem_voucher_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RedeemVoucherData _$RedeemVoucherDataFromJson(Map<String, dynamic> json) =>
    RedeemVoucherData(
      accepted: json['accepted'] as bool?,
      redeemed: json['redeemed'] as bool?,
      saleRef: json['sale_ref'] as String?,
    );

Map<String, dynamic> _$RedeemVoucherDataToJson(RedeemVoucherData instance) =>
    <String, dynamic>{
      'accepted': instance.accepted,
      'redeemed': instance.redeemed,
      'sale_ref': instance.saleRef,
    };
