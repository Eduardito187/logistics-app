import 'package:flutter/foundation.dart';

/// Una línea del balance de un envío: cuántas unidades de un producto se
/// entregaron y cuántas siguen pendientes. Soporta la entrega parcial
/// (`PARTIALLY_DELIVERED`): se ve qué falta producto por producto.
@immutable
class ShipmentBalanceLine {
  const ShipmentBalanceLine({
    required this.sku,
    required this.productName,
    required this.total,
    required this.delivered,
    required this.pending,
  });

  factory ShipmentBalanceLine.fromJson(Map<String, Object?> json) =>
      ShipmentBalanceLine(
        sku: (json['sku'] as String?)?.trim() ?? '',
        productName: (json['product_name'] as String?)?.trim() ?? '',
        total: _asInt(json['total']),
        delivered: _asInt(json['delivered']),
        pending: _asInt(json['pending']),
      );

  final String sku;
  final String productName;
  final int total;
  final int delivered;
  final int pending;

  static int _asInt(Object? value) => value is num ? value.toInt() : 0;
}
