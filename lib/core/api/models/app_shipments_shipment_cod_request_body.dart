// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_shipments_shipment_cod_request_body.g.dart';

@JsonSerializable()
class AppShipmentsShipmentCodRequestBody {
  const AppShipmentsShipmentCodRequestBody({
    required this.codAmountCents,
    this.codCurrency = 'BOB',
  });

  factory AppShipmentsShipmentCodRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppShipmentsShipmentCodRequestBodyFromJson(json);

  /// null clears COD (not cash on delivery).
  @JsonKey(name: 'cod_amount_cents')
  final int? codAmountCents;
  @JsonKey(name: 'cod_currency')
  final String codCurrency;

  Map<String, Object?> toJson() =>
      _$AppShipmentsShipmentCodRequestBodyToJson(this);
}
