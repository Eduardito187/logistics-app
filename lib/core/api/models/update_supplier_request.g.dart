// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_supplier_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateSupplierRequest _$UpdateSupplierRequestFromJson(
  Map<String, dynamic> json,
) => UpdateSupplierRequest(
  legalName: json['legal_name'] as String,
  country: json['country'] as String,
  currency: json['currency'] as String,
  defaultIncoterm: json['default_incoterm'] as String,
  contactName: json['contact_name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$UpdateSupplierRequestToJson(
  UpdateSupplierRequest instance,
) => <String, dynamic>{
  'legal_name': instance.legalName,
  'country': instance.country,
  'currency': instance.currency,
  'default_incoterm': instance.defaultIncoterm,
  'contact_name': instance.contactName,
  'email': instance.email,
  'phone': instance.phone,
};
