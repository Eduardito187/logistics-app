import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/models/network_printer.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/performance/cache_for.dart';

/// Lista de impresoras de red registradas centralmente para la sede del usuario
/// (`GET /app/printers`, `LabelsClient.listAppPrinters`). Es solo informativa:
/// deja ver qué impresoras hay disponibles; no imprime ni configura nada (eso
/// vive en `core/printing` y en el asistente de impresora).
class NodePrintersDataSource {
  const NodePrintersDataSource(this._ref);

  final Ref _ref;

  /// Impresoras disponibles para el usuario (según su sede/rol).
  Future<List<NetworkPrinter>> list() async {
    try {
      final api = _ref.read(logisticsApiProvider);
      final response = await api.labels.listAppPrinters();
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final nodePrintersDataSourceProvider = Provider<NodePrintersDataSource>(
  NodePrintersDataSource.new,
);

/// Impresoras de la sede, con caché corta (la lista casi no cambia en el turno).
final nodePrintersProvider = FutureProvider.autoDispose<List<NetworkPrinter>>((
  ref,
) {
  ref.cacheFor(CacheTtl.long);
  return ref.read(nodePrintersDataSourceProvider).list();
});
