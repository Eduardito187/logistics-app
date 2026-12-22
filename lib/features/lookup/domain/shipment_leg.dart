import 'package:flutter/foundation.dart';

/// Un tramo del itinerario de un envío (`GET /app/shipments/{id}/legs`): un
/// salto entre dos nodos de la red, con quién lo hace (flota propia o
/// transportista) y en qué punto de control va. El backend ya manda la etiqueta
/// legible del punto de control ([controlPointLabel]); la app no la arma.
@immutable
class ShipmentLeg {
  const ShipmentLeg({
    required this.seq,
    required this.haulageMode,
    required this.status,
    required this.controlPoint,
    required this.controlPointLabel,
    this.fromNodeName,
    this.toNodeName,
    this.fromDepartment,
    this.toDepartment,
    this.carrierName,
    this.departedAt,
    this.arrivedAt,
  });

  factory ShipmentLeg.fromJson(Map<String, Object?> json) => ShipmentLeg(
    seq: json['seq'] is num ? (json['seq']! as num).toInt() : 0,
    haulageMode: (json['haulage_mode'] as String?)?.trim() ?? '',
    status: (json['status'] as String?)?.trim() ?? '',
    controlPoint: (json['control_point'] as String?)?.trim() ?? '',
    controlPointLabel: (json['control_point_label'] as String?)?.trim() ?? '',
    fromNodeName: _str(json['from_node_name']),
    toNodeName: _str(json['to_node_name']),
    fromDepartment: _str(json['from_department']),
    toDepartment: _str(json['to_department']),
    carrierName: _str(json['carrier_name']),
    departedAt: _date(json['departed_at']),
    arrivedAt: _date(json['arrived_at']),
  );

  final int seq;

  /// `own_fleet` | `third_party`.
  final String haulageMode;

  /// `pending` | `in_transit` | `closed`.
  final String status;

  /// `not_started` | `in_transit` | `arrived` | `delivered`.
  final String controlPoint;

  /// Etiqueta legible del punto de control (la arma el backend).
  final String controlPointLabel;

  final String? fromNodeName;
  final String? toNodeName;
  final String? fromDepartment;
  final String? toDepartment;

  /// Nombre del transportista (solo en tramos `third_party`).
  final String? carrierName;

  final DateTime? departedAt;
  final DateTime? arrivedAt;

  /// Tramo cerrado (ya pasó): el punto es "entregado" o el estado "closed".
  bool get isDone => controlPoint == 'delivered' || status == 'closed';

  /// Tramo en curso ahora mismo.
  bool get isInTransit =>
      controlPoint == 'in_transit' || status == 'in_transit';

  /// Lo hace un transportista externo (no la flota propia).
  bool get isThirdParty => haulageMode == 'third_party';

  static String? _str(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static DateTime? _date(Object? value) =>
      value is String ? DateTime.tryParse(value) : null;
}
