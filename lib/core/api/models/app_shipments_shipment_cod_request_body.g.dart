// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_shipments_shipment_cod_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppShipmentsShipmentCodRequestBody _$AppShipmentsShipmentCodRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppShipmentsShipmentCodRequestBody(
  codAmountCents: (json['cod_amount_cents'] as num?)?.toInt(),
  codCurrency: json['cod_currency'] as String? ?? 'BOB',
);

Map<String, dynamic> _$AppShipmentsShipmentCodRequestBodyToJson(
  AppShipmentsShipmentCodRequestBody instance,
) => <String, dynamic>{
  'cod_amount_cents': instance.codAmountCents,
  'cod_currency': instance.codCurrency,
};
