import 'package:flutter/foundation.dart';

/// Una ubicación física donde se guarda un SKU dentro de una bodega/sede.
///
/// Es el resultado del buscador de ubicaciones (`GET /app/warehouse/locations`):
/// le dice al preparador en qué zona, pasillo, rack y casillero encontrar el
/// producto, y cuánto hay. El [pathLabel] (p. ej. "A · 01 · 03 · B") es la guía
/// legible que se muestra en grande; el resto (coordenadas y dimensiones) es
/// para usos futuros (mapa de la bodega) y puede venir en `null`.
@immutable
class WarehouseLocation {
  const WarehouseLocation({
    required this.locationId,
    required this.code,
    required this.sku,
    required this.quantity,
    this.nodeId,
    this.zone,
    this.aisle,
    this.rack,
    this.bin,
    this.pathLabel,
    this.posX,
    this.posY,
    this.posZ,
    this.dimW,
    this.dimD,
    this.dimH,
  });

  factory WarehouseLocation.fromJson(Map<String, Object?> json) {
    String? str(Object? v) {
      final s = v is String ? v.trim() : null;
      return s == null || s.isEmpty ? null : s;
    }

    double? dbl(Object? v) => v is num ? v.toDouble() : null;

    return WarehouseLocation(
      locationId: str(json['location_id']) ?? '',
      code: str(json['code']) ?? '',
      sku: str(json['sku']) ?? '',
      quantity: json['quantity'] is num
          ? (json['quantity']! as num).toInt()
          : 0,
      nodeId: str(json['node_id']),
      zone: str(json['zone']),
      aisle: str(json['aisle']),
      rack: str(json['rack']),
      bin: str(json['bin']),
      pathLabel: str(json['path_label']),
      posX: dbl(json['pos_x']),
      posY: dbl(json['pos_y']),
      posZ: dbl(json['pos_z']),
      dimW: dbl(json['dim_w']),
      dimD: dbl(json['dim_d']),
      dimH: dbl(json['dim_h']),
    );
  }

  /// Identificador de la ubicación (no se muestra: es técnico).
  final String locationId;

  /// Código legible de la ubicación (p. ej. "A-01-03-B").
  final String code;

  /// SKU que vive en esta ubicación.
  final String sku;

  /// Cantidad en esta ubicación.
  final int quantity;

  /// Nodo/sede dueño de la ubicación (técnico; no se muestra).
  final String? nodeId;

  final String? zone;
  final String? aisle;
  final String? rack;
  final String? bin;

  /// Guía legible de la ruta a la ubicación, p. ej. "A · 01 · 03 · B".
  final String? pathLabel;

  // Coordenadas y dimensiones (para un futuro mapa de bodega).
  final double? posX;
  final double? posY;
  final double? posZ;
  final double? dimW;
  final double? dimD;
  final double? dimH;

  /// Guía a mostrar en grande: el [pathLabel] del backend o, si falta, el
  /// [code] armado a partir de zona/pasillo/rack/casillero.
  String get displayPath {
    final label = pathLabel;
    if (label != null) return label;
    final parts = [zone, aisle, rack, bin].whereType<String>().toList();
    if (parts.isNotEmpty) return parts.join(' · ');
    return code;
  }

  @override
  bool operator ==(Object other) =>
      other is WarehouseLocation &&
      other.locationId == locationId &&
      other.code == code &&
      other.sku == sku &&
      other.quantity == quantity &&
      other.nodeId == nodeId &&
      other.zone == zone &&
      other.aisle == aisle &&
      other.rack == rack &&
      other.bin == bin &&
      other.pathLabel == pathLabel;

  @override
  int get hashCode => Object.hash(
    locationId,
    code,
    sku,
    quantity,
    nodeId,
    zone,
    aisle,
    rack,
    bin,
    pathLabel,
  );
}
