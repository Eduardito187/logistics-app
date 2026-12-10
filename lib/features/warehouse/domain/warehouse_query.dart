import 'package:flutter/foundation.dart';

/// Parámetros del buscador de ubicaciones por SKU. Es la clave de la
/// `FutureProvider.family`, así que debe comparar por valor (dos búsquedas
/// iguales reusan la misma consulta/caché).
@immutable
class WarehouseQuery {
  const WarehouseQuery({required this.sku, this.nodeId, this.withStock = true});

  /// SKU a buscar (ya recortado). El backend lo limita a 120 caracteres.
  final String sku;

  /// Sede donde buscar (opcional; si es `null` el backend usa la del usuario).
  final String? nodeId;

  /// Solo ubicaciones con stock (por defecto `true`, como el contrato).
  final bool withStock;

  @override
  bool operator ==(Object other) =>
      other is WarehouseQuery &&
      other.sku == sku &&
      other.nodeId == nodeId &&
      other.withStock == withStock;

  @override
  int get hashCode => Object.hash(sku, nodeId, withStock);
}
