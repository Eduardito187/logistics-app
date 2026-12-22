// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_terms.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusinessTerms _$BusinessTermsFromJson(Map<String, dynamic> json) =>
    BusinessTerms(
      segment: json['segment'] == null
          ? null
          : Segment.fromJson(json['segment'] as String),
      paymentTerm: json['payment_term'] == null
          ? null
          : PaymentTerm.fromJson(json['payment_term'] as String),
      defaultTransportMode: json['default_transport_mode'] == null
          ? null
          : DefaultTransportMode.fromJson(
              json['default_transport_mode'] as String,
            ),
    );

Map<String, dynamic> _$BusinessTermsToJson(BusinessTerms instance) =>
    <String, dynamic>{
      'segment': instance.segment,
      'payment_term': instance.paymentTerm,
      'default_transport_mode': instance.defaultTransportMode,
    };
