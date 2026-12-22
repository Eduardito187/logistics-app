// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sku_velocity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SkuVelocity _$SkuVelocityFromJson(Map<String, dynamic> json) => SkuVelocity(
  sku: json['sku'] as String,
  outflowQty: (json['outflow_qty'] as num).toInt(),
  movements: (json['movements'] as num).toInt(),
  abcClass: SkuVelocityAbcClass.fromJson(json['abc_class'] as String),
  sharePct: (json['share_pct'] as num).toDouble(),
);

Map<String, dynamic> _$SkuVelocityToJson(SkuVelocity instance) =>
    <String, dynamic>{
      'sku': instance.sku,
      'outflow_qty': instance.outflowQty,
      'movements': instance.movements,
      'abc_class': instance.abcClass,
      'share_pct': instance.sharePct,
    };
