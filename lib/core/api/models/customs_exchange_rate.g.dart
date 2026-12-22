// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customs_exchange_rate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomsExchangeRate _$CustomsExchangeRateFromJson(Map<String, dynamic> json) =>
    CustomsExchangeRate(
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      rateMicros: (json['rate_micros'] as num).toInt(),
    );

Map<String, dynamic> _$CustomsExchangeRateToJson(
  CustomsExchangeRate instance,
) => <String, dynamic>{
  'from_currency': instance.fromCurrency,
  'to_currency': instance.toCurrency,
  'rate_micros': instance.rateMicros,
};
