// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Supplier _$SupplierFromJson(Map<String, dynamic> json) => Supplier(
  id: json['id'] as String?,
  legalName: json['legal_name'] as String?,
  taxId: json['tax_id'] as String?,
  country: json['country'] as String?,
  currency: json['currency'] as String?,
  defaultIncoterm: json['default_incoterm'] as String?,
  status: json['status'] == null
      ? null
      : SupplierStatus.fromJson(json['status'] as String),
  contact: json['contact'] == null
      ? null
      : Contact.fromJson(json['contact'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SupplierToJson(Supplier instance) => <String, dynamic>{
  'id': instance.id,
  'legal_name': instance.legalName,
  'tax_id': instance.taxId,
  'country': instance.country,
  'currency': instance.currency,
  'default_incoterm': instance.defaultIncoterm,
  'status': instance.status,
  'contact': instance.contact,
};
