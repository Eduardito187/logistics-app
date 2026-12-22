import 'package:flutter/foundation.dart';

import 'shipment_balance_line.dart';

/// Balance de un envío: cuántas unidades se entregaron y cuántas faltan, en
/// total y por producto. Lo expone el backend en `GET /app/shipments/{id}/
/// balance`; sirve para mostrar entregas parciales ("Entregado 2 de 7").
@immutable
class ShipmentBalance {
  const ShipmentBalance({
    required this.shipmentId,
    required this.orderReference,
    required this.status,
    required this.totalUnits,
    required this.deliveredUnits,
    required this.pendingUnits,
    required this.lines,
  });

  factory ShipmentBalance.fromJson(Map<String, Object?> json) {
    final rawLines = json['lines'];
    return ShipmentBalance(
      shipmentId: (json['shipment_id'] as String?)?.trim() ?? '',
      orderReference: (json['order_reference'] as String?)?.trim() ?? '',
      status: (json['status'] as String?)?.trim() ?? '',
      totalUnits: _asInt(json['total_units']),
      deliveredUnits: _asInt(json['delivered_units']),
      pendingUnits: _asInt(json['pending_units']),
      lines: rawLines is List
          ? [
              for (final line in rawLines)
                if (line is Map)
                  ShipmentBalanceLine.fromJson(line.cast<String, Object?>()),
            ]
          : const [],
    );
  }

  final String shipmentId;
  final String orderReference;
  final String status;
  final int totalUnits;
  final int deliveredUnits;
  final int pendingUnits;
  final List<ShipmentBalanceLine> lines;

  /// Entrega parcial: hay unidades entregadas y todavía quedan pendientes.
  bool get isPartial => deliveredUnits > 0 && pendingUnits > 0;

  /// Tiene algo que mostrar (evita una tarjeta vacía si el backend devolvió
  /// ceros sin líneas).
  bool get hasData => totalUnits > 0 || lines.isNotEmpty;

  static int _asInt(Object? value) => value is num ? value.toInt() : 0;
}
