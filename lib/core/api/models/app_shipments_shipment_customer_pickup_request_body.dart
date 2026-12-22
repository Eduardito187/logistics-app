// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'proof_kind.dart';

part 'app_shipments_shipment_customer_pickup_request_body.g.dart';

@JsonSerializable()
class AppShipmentsShipmentCustomerPickupRequestBody {
  const AppShipmentsShipmentCustomerPickupRequestBody({
    required this.proofKind,
    required this.capturedBy,
    this.proofReference,
    this.hasPhoto,
    this.occurredAt,
  });

  factory AppShipmentsShipmentCustomerPickupRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppShipmentsShipmentCustomerPickupRequestBodyFromJson(json);

  @JsonKey(name: 'proof_kind')
  final ProofKind proofKind;

  /// URL/path de la foto o firma ya subida. OPCIONAL en el cierre offline-first: si no viene, hace falta `has_photo: true` con `proof_kind: photo` (la foto llega después por la cola de fotos del envío, POST /app/deliveries/photos). Online, la app sube la foto primero y manda el path real acá.
  ///
  @JsonKey(name: 'proof_reference')
  final String? proofReference;

  /// Offline-first (igual que el POD asíncrono): true cuando se cerró con una foto que todavía no subió. Vale como prueba cumplida cuando NO viene `proof_reference` (solo con `proof_kind: photo`); el binario se liga async por POST /app/deliveries/photos.
  ///
  @JsonKey(name: 'has_photo')
  final bool? hasPhoto;
  @JsonKey(name: 'captured_by')
  final String capturedBy;
  @JsonKey(name: 'occurred_at')
  final DateTime? occurredAt;

  Map<String, Object?> toJson() =>
      _$AppShipmentsShipmentCustomerPickupRequestBodyToJson(this);
}
