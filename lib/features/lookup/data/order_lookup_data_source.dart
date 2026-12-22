import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/export.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../domain/shipment_balance.dart';
import '../domain/shipment_leg.dart';

/// Consulta ABIERTA de pedidos (`GET /app/orders/lookup`): cualquier rol puede
/// consultar cualquier pedido por su código o por la etiqueta de un producto,
/// tenga o no permiso para procesarlo. Es solo lectura.
class OrderLookupDataSource {
  const OrderLookupDataSource(this._ref);

  final Ref _ref;

  /// Pedidos que coinciden con [query] (código, etiqueta, cliente o documento).
  /// Sin coincidencias devuelve la lista vacía (el backend responde 404).
  Future<List<OrderLookupItem>> search(String query) async {
    try {
      final res = await _ref
          .read(logisticsApiProvider)
          .shipments
          .lookupOrders(q: query);
      return res.data;
    } on DioException catch (e) {
      final error = ApiException.fromDio(e);
      if (error.status == 404) return const <OrderLookupItem>[];
      throw error;
    }
  }

  /// Balance de un envío (entregado vs pendiente, total y por producto). Dio
  /// directo: aún no está en el cliente generado. Degrada a `null` si el backend
  /// no lo expone todavía (404/405) o no hay red → la sección no se muestra.
  Future<ShipmentBalance?> getBalance(String shipmentId) async {
    try {
      final res = await _ref
          .read(dioProvider)
          .get<Map<String, Object?>>(
            '/app/shipments/${Uri.encodeComponent(shipmentId)}/balance',
          );
      final data = res.data?['data'];
      if (data is Map) {
        return ShipmentBalance.fromJson(data.cast<String, Object?>());
      }
      return null;
    } on DioException {
      return null;
    }
  }

  /// Itinerario del envío por tramos (legs), ordenado por `seq`. Dio directo;
  /// degrada a lista vacía si el backend no lo expone o no hay red → la sección
  /// del recorrido no se muestra.
  Future<List<ShipmentLeg>> getItinerary(String shipmentId) async {
    try {
      final res = await _ref
          .read(dioProvider)
          .get<Map<String, Object?>>(
            '/app/shipments/${Uri.encodeComponent(shipmentId)}/legs',
          );
      final data = res.data?['data'];
      if (data is! List) return const <ShipmentLeg>[];
      final legs = [
        for (final leg in data)
          if (leg is Map) ShipmentLeg.fromJson(leg.cast<String, Object?>()),
      ]..sort((a, b) => a.seq.compareTo(b.seq));
      return legs;
    } on DioException {
      return const <ShipmentLeg>[];
    }
  }
}

final orderLookupDataSourceProvider = Provider<OrderLookupDataSource>(
  OrderLookupDataSource.new,
);

/// Balance de un envío por su id. `autoDispose`: solo vive mientras la tarjeta
/// del pedido está en pantalla.
final shipmentBalanceProvider = FutureProvider.autoDispose
    .family<ShipmentBalance?, String>(
      (ref, shipmentId) =>
          ref.read(orderLookupDataSourceProvider).getBalance(shipmentId),
    );

/// Itinerario (tramos) de un envío por su id.
final shipmentItineraryProvider = FutureProvider.autoDispose
    .family<List<ShipmentLeg>, String>(
      (ref, shipmentId) =>
          ref.read(orderLookupDataSourceProvider).getItinerary(shipmentId),
    );
