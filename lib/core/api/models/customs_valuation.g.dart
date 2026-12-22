// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customs_valuation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomsValuation _$CustomsValuationFromJson(Map<String, dynamic> json) =>
    CustomsValuation(
      currency: json['currency'] as String,
      fobCents: (json['fob_cents'] as num).toInt(),
      freightCents: (json['freight_cents'] as num).toInt(),
      insuranceCents: (json['insurance_cents'] as num).toInt(),
      cifCents: (json['cif_cents'] as num).toInt(),
    );

Map<String, dynamic> _$CustomsValuationToJson(CustomsValuation instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'fob_cents': instance.fobCents,
      'freight_cents': instance.freightCents,
      'insurance_cents': instance.insuranceCents,
      'cif_cents': instance.cifCents,
    };
