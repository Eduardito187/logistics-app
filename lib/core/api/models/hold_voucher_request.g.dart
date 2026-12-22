// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hold_voucher_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HoldVoucherRequest _$HoldVoucherRequestFromJson(Map<String, dynamic> json) =>
    HoldVoucherRequest(
      channel: json['channel'] as String?,
      storeCode: json['store_code'] as String?,
      ttlMinutes: (json['ttl_minutes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HoldVoucherRequestToJson(HoldVoucherRequest instance) =>
    <String, dynamic>{
      'channel': instance.channel,
      'store_code': instance.storeCode,
      'ttl_minutes': instance.ttlMinutes,
    };
