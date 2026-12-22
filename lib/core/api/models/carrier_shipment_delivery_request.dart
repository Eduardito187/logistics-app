// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'carrier_shipment_delivery_request.g.dart';

/// POD por envio del tercerizado. Todos opcionales; sin delivered_at se usa la hora actual.
@JsonSerializable()
class CarrierShipmentDeliveryRequest {
  const CarrierShipmentDeliveryRequest({
    this.photoUrl,
    this.evidenceId,
    this.deliveredAt,
  });

  factory CarrierShipmentDeliveryRequest.fromJson(Map<String, Object?> json) =>
      _$CarrierShipmentDeliveryRequestFromJson(json);

  /// Referencia/URL de la foto subida
  @JsonKey(name: 'photo_url')
  final String? photoUrl;
  @JsonKey(name: 'evidence_id')
  final String? evidenceId;
  @JsonKey(name: 'delivered_at')
  final DateTime? deliveredAt;

  Map<String, Object?> toJson() => _$CarrierShipmentDeliveryRequestToJson(this);
}
