import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/performance/cache_for.dart';
import '../../domain/carrier_hub.dart';

/// Hubs de transportista disponibles para una parada
/// (`GET /app/deliveries/{shipmentId}/carrier-hubs`): poblan el selector de
/// "Entregar al transportista" para que el chofer no tipee el `node_id` a mano.
///
/// Va por **Dio directo**: el contrato todavía no está en el cliente generado
/// (entra con el próximo regen; ya coordinado con el backend). Sin hubs (404 o
/// lista vacía) devuelve la lista vacía y la pantalla cae al ingreso manual.
class CarrierHubsDataSource {
  const CarrierHubsDataSource(this._ref);

  final Ref _ref;

  Dio get _dio => _ref.read(dioProvider);

  Future<List<CarrierHub>> forShipment(String shipmentId) async {
    try {
      final res = await _dio.get<Map<String, Object?>>(
        '/app/deliveries/$shipmentId/carrier-hubs',
      );
      final raw = res.data?['data'];
      if (raw is! List) return const <CarrierHub>[];
      return [
        for (final item in raw)
          if (item is Map<String, Object?>) CarrierHub.fromJson(item),
      ].where((h) => h.nodeId.isNotEmpty).toList();
    } on DioException catch (e) {
      final error = ApiException.fromDio(e);
      if (error.status == 404) return const <CarrierHub>[];
      throw error;
    }
  }
}

final carrierHubsDataSourceProvider = Provider<CarrierHubsDataSource>(
  CarrierHubsDataSource.new,
);

/// Hubs de transportista de una parada, con caché corta para volver sin spinner.
final carrierHubsProvider = FutureProvider.autoDispose
    .family<List<CarrierHub>, String>((ref, shipmentId) {
      ref.cacheFor(CacheTtl.short);
      return ref.read(carrierHubsDataSourceProvider).forShipment(shipmentId);
    });
