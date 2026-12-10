import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/performance/cache_for.dart';
import '../domain/warehouse_location.dart';
import '../domain/warehouse_query.dart';

/// Buscador de ubicaciones por SKU (`GET /app/warehouse/locations`). Es solo
/// lectura online: dice en qué zona/pasillo/rack/casillero está un producto y
/// cuánto hay.
///
/// Va por **Dio directo**: el contrato todavía no está en el cliente generado
/// (§11.5 del contrato, derivado al backend). Sin coincidencias (404) devuelve
/// la lista vacía; cualquier otro error de Dio se normaliza a [ApiException].
class WarehouseLocationsDataSource {
  const WarehouseLocationsDataSource(this._ref);

  final Ref _ref;

  Dio get _dio => _ref.read(dioProvider);

  /// Ubicaciones que coinciden con [query]. Lista vacía si no hay ninguna.
  Future<List<WarehouseLocation>> search(WarehouseQuery query) async {
    final sku = query.sku.trim();
    if (sku.isEmpty) return const <WarehouseLocation>[];
    try {
      final res = await _dio.get<Map<String, Object?>>(
        '/app/warehouse/locations',
        queryParameters: {
          'sku': sku,
          if (query.nodeId != null) 'node_id': query.nodeId,
          'with_stock': query.withStock,
        },
      );
      final raw = res.data?['data'];
      if (raw is! List) return const <WarehouseLocation>[];
      return [
        for (final item in raw)
          if (item is Map<String, Object?>) WarehouseLocation.fromJson(item),
      ];
    } on DioException catch (e) {
      final error = ApiException.fromDio(e);
      if (error.status == 404) return const <WarehouseLocation>[];
      throw error;
    }
  }
}

final warehouseLocationsDataSourceProvider =
    Provider<WarehouseLocationsDataSource>(WarehouseLocationsDataSource.new);

/// Ubicaciones de un SKU, con caché corta para volver a la pantalla sin spinner.
/// Es `autoDispose` + `family`: una clave por búsqueda.
final warehouseLocationsProvider = FutureProvider.autoDispose
    .family<List<WarehouseLocation>, WarehouseQuery>((ref, query) {
      ref.cacheFor(CacheTtl.short);
      return ref.read(warehouseLocationsDataSourceProvider).search(query);
    });
