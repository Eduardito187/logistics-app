// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_supplier_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterSupplierRequest _$RegisterSupplierRequestFromJson(
  Map<String, dynamic> json,
) => RegisterSupplierRequest(
  legalName: json['legal_name'] as String,
  taxId: json['tax_id'] as String,
  country: json['country'] as String,
  currency: json['currency'] as String,
  defaultIncoterm: json['default_incoterm'] as String,
  contactName: json['contact_name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$RegisterSupplierRequestToJson(
  RegisterSupplierRequest instance,
) => <String, dynamic>{
  'legal_name': instance.legalName,
  'tax_id': instance.taxId,
  'country': instance.country,
  'currency': instance.currency,
  'default_incoterm': instance.defaultIncoterm,
  'contact_name': instance.contactName,
  'email': instance.email,
  'phone': instance.phone,
};
