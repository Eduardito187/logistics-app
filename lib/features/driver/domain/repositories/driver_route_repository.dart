import '../../../../core/api/export.dart';

/// Contrato de la hoja de ruta del chofer y de las entregas de un vehículo
/// (módulo `execution` del backend). La capa `data` lo implementa; la
/// `presentation` sólo lo conoce a través de los casos de uso. Lanza
/// `ApiException` ante un error.
abstract interface class DriverRouteRepository {
  /// Ruta del vehículo (paradas ordenadas). Sin fecha = ruta ABIERTA del camión
  /// (de cualquier día; midnight-safe). Con fecha = la de ese día.
  Future<DriverRoute> getDriverRoute({
    required String vehicleId,
    DateTime? date,
  });

  /// Detalle del envío de una parada (teléfono del cliente y productos).
  Future<Shipment> getShipment({required String shipmentId});

  /// Entregas asignadas al vehículo (hoja de ruta de carga).
  Future<List<Delivery>> listVehicleDeliveries({required String vehicleId});

  /// Estado detallado de la entrega de un envío (status real + escaneos).
  Future<Delivery> getDeliveryState({required String shipmentId});

  /// Arma la ruta del día del vehículo a partir del plan publicado.
  Future<void> assembleDailyRoute({
    required String vehicleId,
    required DateTime date,
  });

  /// Reordena las paradas pendientes+saltadas de la ruta abierta del camión.
  /// [shipmentIds] = esos envíos en el nuevo orden. Devuelve la ruta
  /// actualizada por el backend.
  Future<DriverRoute> reorderRouteStops({
    required String vehicleId,
    required List<String> shipmentIds,
    required DateTime occurredAt,
  });
}
