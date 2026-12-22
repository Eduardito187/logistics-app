// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_stop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NextStop _$NextStopFromJson(Map<String, dynamic> json) => NextStop(
  orderReference: json['order_reference'] as String,
  customerName: json['customer_name'] as String,
  address: json['address'] as String,
  etaIso: json['eta_iso'] == null
      ? null
      : DateTime.parse(json['eta_iso'] as String),
);

Map<String, dynamic> _$NextStopToJson(NextStop instance) => <String, dynamic>{
  'order_reference': instance.orderReference,
  'customer_name': instance.customerName,
  'address': instance.address,
  'eta_iso': instance.etaIso?.toIso8601String(),
};
