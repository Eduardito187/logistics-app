// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lines5.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Lines5 _$Lines5FromJson(Map<String, dynamic> json) => Lines5(
  sku: json['sku'] as String,
  productName: json['product_name'] as String,
  total: (json['total'] as num).toInt(),
  delivered: (json['delivered'] as num).toInt(),
  pending: (json['pending'] as num).toInt(),
);

Map<String, dynamic> _$Lines5ToJson(Lines5 instance) => <String, dynamic>{
  'sku': instance.sku,
  'product_name': instance.productName,
  'total': instance.total,
  'delivered': instance.delivered,
  'pending': instance.pending,
};
