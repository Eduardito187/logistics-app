// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierEnvelope _$SupplierEnvelopeFromJson(Map<String, dynamic> json) =>
    SupplierEnvelope(
      data: json['data'] == null
          ? null
          : Supplier.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SupplierEnvelopeToJson(SupplierEnvelope instance) =>
    <String, dynamic>{'data': instance.data};
