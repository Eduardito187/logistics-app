import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/export.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_client.dart';

/// Única clase del feature que toca `api.execution` (y el detalle del envío en
/// `api.shipments`). Cada método espeja un endpoint, devuelve el modelo del
/// contrato desde `.data` y normaliza el error de Dio a [ApiException].
class DriverRouteDataSource {
  const DriverRouteDataSource(this._ref);

  final Ref _ref;

  Future<DriverRoute> getDriverRoute({
    required String vehicleId,
    DateTime? date,
  }) async {
    final api = _ref.read(logisticsApiProvider);
    try {
      // Sin `date`, el cliente omite el query y el backend devuelve la ruta
      // ABIERTA del camión (de cualquier día) → midnight-safe.
      final response = await api.execution.getDriverRoute(
        vehicleId: vehicleId,
        date: date,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Detalle del envío: cliente, teléfono, dirección y productos (líneas).
  Future<Shipment> getShipment({required String shipmentId}) async {
    final api = _ref.read(logisticsApiProvider);
    try {
      final response = await api.shipments.getShipment(shipment: shipmentId);
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<Delivery>> listVehicleDeliveries({
    required String vehicleId,
  }) async {
    final api = _ref.read(logisticsApiProvider);
    try {
      final response = await api.execution.listVehicleDeliveries(
        vehicleId: vehicleId,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<Delivery> getDeliveryState({required String shipmentId}) async {
    final api = _ref.read(logisticsApiProvider);
    try {
      final response = await api.execution.getDeliveryState(
        shipmentId: shipmentId,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> assembleDailyRoute({
    required String vehicleId,
    required AppVehiclesVehicleIdRouteRequestBody body,
  }) async {
    final api = _ref.read(logisticsApiProvider);
    try {
      await api.execution.assembleDailyRoute(vehicleId: vehicleId, body: body);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Reordena las paradas PENDIENTES+saltadas de la ruta ABIERTA del camión.
  /// [shipmentIds] = todos esos envíos en el orden deseado. Devuelve la ruta
  /// actualizada (el backend es la fuente de verdad del nuevo orden).
  ///
  /// Dio directo: el endpoint todavía no está en el cliente generado (se
  /// cablea al regenerar). Ver [[backend-coordination]].
  Future<DriverRoute> reorderRouteStops({
    required String vehicleId,
    required List<String> shipmentIds,
    required DateTime occurredAt,
  }) async {
    final dio = _ref.read(dioProvider);
    try {
      final response = await dio.post<Map<String, Object?>>(
        '/app/vehicles/${Uri.encodeComponent(vehicleId)}/route/reorder',
        data: <String, Object?>{
          'shipment_ids': shipmentIds,
          // Reloj del dispositivo (date-time ISO-8601).
          'occurred_at': occurredAt.toUtc().toIso8601String(),
        },
      );
      final data = response.data?['data'];
      if (data is! Map) {
        throw const ApiException(
          status: 0,
          title: 'Respuesta inesperada',
          detail: 'No se pudo leer la ruta reordenada.',
        );
      }
      return DriverRoute.fromJson(data.cast<String, Object?>());
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final driverRouteDataSourceProvider = Provider<DriverRouteDataSource>(
  DriverRouteDataSource.new,
);
