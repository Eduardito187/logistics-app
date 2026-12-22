// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_deliveries_shipment_id_carrier_handoff_request_body.g.dart';

@JsonSerializable()
class AppDeliveriesShipmentIdCarrierHandoffRequestBody {
  const AppDeliveriesShipmentIdCarrierHandoffRequestBody({
    required this.carrierHubNodeId,
    this.carrierId,
    this.occurredAt,
    this.lat,
    this.lng,
  });

  factory AppDeliveriesShipmentIdCarrierHandoffRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppDeliveriesShipmentIdCarrierHandoffRequestBodyFromJson(json);

  /// Nodo (carrier_hub) donde se deja la carga.
  @JsonKey(name: 'carrier_hub_node_id')
  final String carrierHubNodeId;

  /// Transportadora que recibe la carga. Opcional.
  @JsonKey(name: 'carrier_id')
  final String? carrierId;

  /// Momento del handoff. Si se omite, la hora del servidor.
  @JsonKey(name: 'occurred_at')
  final DateTime? occurredAt;
  final num? lat;
  final num? lng;

  Map<String, Object?> toJson() =>
      _$AppDeliveriesShipmentIdCarrierHandoffRequestBodyToJson(this);
}
