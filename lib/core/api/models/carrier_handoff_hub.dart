// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'carrier_handoff_hub.g.dart';

/// Nodo válido para dejar la carga al tercerizar un envío (carrier_hub/agency activo).
@JsonSerializable()
class CarrierHandoffHub {
  const CarrierHandoffHub({
    required this.nodeId,
    required this.name,
    required this.nodeCode,
    required this.city,
    required this.carrierId,
    required this.carrierName,
  });

  factory CarrierHandoffHub.fromJson(Map<String, Object?> json) =>
      _$CarrierHandoffHubFromJson(json);

  @JsonKey(name: 'node_id')
  final String nodeId;
  final String name;
  @JsonKey(name: 'node_code')
  final String nodeCode;
  final String? city;

  /// Transportadora asociada al hub. Hoy siempre null (sin vínculo nodo->transportadora).
  @JsonKey(name: 'carrier_id')
  final String? carrierId;

  /// Nombre de la transportadora. Hoy siempre null.
  @JsonKey(name: 'carrier_name')
  final String? carrierName;

  Map<String, Object?> toJson() => _$CarrierHandoffHubToJson(this);
}
