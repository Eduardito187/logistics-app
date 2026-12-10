import '../../../../core/api/models/carrier_corridor.dart' as api;
import '../../../../core/api/models/corridor_type.dart';
import '../../../../core/api/models/settlement.dart';
import '../../../../core/api/models/vehicle_class.dart';

/// Un corredor real del transportista: el par origen→destino (claves del
/// backend, p. ej. `cd-santa-cruz`) junto con su tipo.
///
/// La fuente de verdad es el catálogo del backend
/// (`GET /app/carriers/corridors`), que además trae etiquetas legibles y las
/// clases de vehículo con tarifa. Si ese endpoint no responde se cae a las
/// liquidaciones del propio transportista (`corridor_from` / `corridor_to` /
/// `corridor_type`), que no traen etiquetas ni clases. En ambos casos elegir
/// uno de estos corredores garantiza que la consulta de tarifa no termine en
/// 404 (`from`/`to` son exactamente los slugs que acepta la tarifa).
class CarrierCorridor {
  const CarrierCorridor({
    required this.from,
    required this.to,
    required this.type,
    this.fromLabel,
    this.toLabel,
    this.vehicleClasses = const [],
  });

  /// Mapea el modelo del catálogo generado al modelo de dominio. Trae las
  /// etiquetas de display y las clases de vehículo con tarifa del corredor.
  factory CarrierCorridor.fromApi(api.CarrierCorridor model) => CarrierCorridor(
    from: model.from,
    to: model.to,
    type: model.corridorType,
    fromLabel: model.fromLabel,
    toLabel: model.toLabel,
    vehicleClasses: model.vehicleClasses,
  );

  /// Pares únicos origen→destino (con su tipo) presentes en [settlements],
  /// ordenados de forma estable para que la lista no baile entre consultas.
  /// Descarta tipos desconocidos y claves vacías: no se puede consultar con
  /// ellos. Las liquidaciones no traen etiquetas ni clases: quedan en
  /// null/vacío (es el camino de respaldo).
  static List<CarrierCorridor> uniqueFrom(List<Settlement> settlements) {
    final unique = <String, CarrierCorridor>{};
    for (final settlement in settlements) {
      final from = settlement.corridorFrom.trim();
      final to = settlement.corridorTo.trim();
      if (from.isEmpty || to.isEmpty) continue;
      if (settlement.corridorType == CorridorType.$unknown) continue;
      final corridor = CarrierCorridor(
        from: from,
        to: to,
        type: settlement.corridorType,
      );
      unique.putIfAbsent(corridor.key, () => corridor);
    }
    final list = unique.values.toList()..sort((a, b) => a.key.compareTo(b.key));
    return list;
  }

  final String from;
  final String to;
  final CorridorType type;

  /// Nombre legible del origen (solo display). Null en el camino de respaldo.
  final String? fromLabel;

  /// Nombre legible del destino (solo display). Null en el camino de respaldo.
  final String? toLabel;

  /// Clases de vehículo con tarifa en este corredor. Vacío en el respaldo.
  final List<VehicleClass> vehicleClasses;

  /// Clave de identidad (también usada para ordenar y deduplicar). La identidad
  /// es el par origen→destino + tipo: las etiquetas y clases no la cambian, así
  /// el comportamiento del selector es estable venga del catálogo o del
  /// respaldo.
  String get key => '$from|$to|${type.name}';

  @override
  bool operator ==(Object other) =>
      other is CarrierCorridor &&
      other.from == from &&
      other.to == to &&
      other.type == type;

  @override
  int get hashCode => Object.hash(from, to, type);

  @override
  String toString() => 'CarrierCorridor($key)';
}
