// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'failed_delivery_request.g.dart';

@JsonSerializable()
class FailedDeliveryRequest {
  const FailedDeliveryRequest({
    required this.shipmentId,
    required this.unitId,
    required this.lat,
    required this.lng,
    required this.occurredAt,
    required this.reason,
    this.hasPhoto = false,
    this.deviceId,
    this.userId,
    this.idempotencyKey,
    this.note,
    this.photoPath,
  });

  factory FailedDeliveryRequest.fromJson(Map<String, Object?> json) =>
      _$FailedDeliveryRequestFromJson(json);

  @JsonKey(name: 'shipment_id')
  final String shipmentId;

  /// Producto escaneado
  @JsonKey(name: 'unit_id')
  final String unitId;
  final double lat;
  final double lng;

  /// Momento del escaneo, fijado por la app en terreno (offline-first)
  @JsonKey(name: 'occurred_at')
  final DateTime occurredAt;

  /// Puede inyectarlo el token de Auth; opcional en el cuerpo
  @JsonKey(name: 'device_id')
  final String? deviceId;

  /// Puede inyectarlo el token de Auth; opcional en el cuerpo
  @JsonKey(name: 'user_id')
  final String? userId;

  /// Clave de idempotencia; alternativa al header Idempotency-Key. Obligatoria por una de las dos vías; no puede ir vacía.
  @JsonKey(name: 'idempotency_key')
  final String? idempotencyKey;

  /// Code (slug) de un motivo ACTIVO del catálogo configurable (GET /app/config/failure-reasons). Los 5 de fábrica siguen válidos. Un code fuera del catálogo activo → 422.
  final String reason;

  /// Nota libre; obligatoria si el motivo elegido exige nota (requires_note), validada en el backend.
  final String? note;

  /// Referencia de foto (de /app/deliveries/photos), si ya se subió. Opcional.
  @JsonKey(name: 'photo_path')
  final String? photoPath;

  /// La foto de la fallida se sube por una cola APARTE, offline-first (POST /app/deliveries/photos, ligada por shipment_id), así que al registrar la fallida puede no estar subida todavía. Por eso la exigencia de foto (requires_photo) NO se valida contra el archivo: se da por cumplida si vino `photo_path` O si la app marca `has_photo=true` (ya la encoló). Si el motivo exige foto y no llega ni `photo_path` ni `has_photo=true` → 422.
  @JsonKey(name: 'has_photo')
  final bool hasPhoto;

  Map<String, Object?> toJson() => _$FailedDeliveryRequestToJson(this);
}
