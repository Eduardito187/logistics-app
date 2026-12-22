// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validate_voucher_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ValidateVoucherRequest _$ValidateVoucherRequestFromJson(
  Map<String, dynamic> json,
) => ValidateVoucherRequest(
  code: json['code'] as String,
  storeCode: json['store_code'] as String?,
  customerEmail: json['customer_email'] as String?,
);

Map<String, dynamic> _$ValidateVoucherRequestToJson(
  ValidateVoucherRequest instance,
) => <String, dynamic>{
  'code': instance.code,
  'store_code': instance.storeCode,
  'customer_email': instance.customerEmail,
};
