// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hold_voucher_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HoldVoucherData _$HoldVoucherDataFromJson(Map<String, dynamic> json) =>
    HoldVoucherData(
      accepted: json['accepted'] as bool?,
      held: json['held'] as bool?,
      ttlMinutes: (json['ttl_minutes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HoldVoucherDataToJson(HoldVoucherData instance) =>
    <String, dynamic>{
      'accepted': instance.accepted,
      'held': instance.held,
      'ttl_minutes': instance.ttlMinutes,
    };
