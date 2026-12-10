import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/export.dart';

/// Paradas que el chofer SALTÓ en este teléfono (seguir con la siguiente y
/// volver después). El backend las deja pendientes; acá se recuerda cuáles
/// saltar en la selección de "parada en curso" para que la entrega avance a la
/// siguiente sin esperar a la red (offline-first). Al retomarla ("Retomar") o
/// cuando el backend la devuelve resuelta, se quita del set.
///
/// No hay estado "saltada" en `DriverRouteStopStatus`: una parada saltada sigue
/// PENDIENTE; solo se difiere al final de la ruta.
class LocallySkippedStops extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  bool contains(String stopId) => state.contains(stopId);

  /// Marca [stopId] como saltada. Sin cambios no notifica.
  void skip(String stopId) {
    if (state.contains(stopId)) return;
    state = {...state, stopId};
  }

  /// Quita [stopId] del set (el chofer la retomó).
  void unskip(String stopId) {
    if (!state.contains(stopId)) return;
    state = {...state}..remove(stopId);
  }

  /// Quita las paradas que [route] ya trae resueltas (entregadas/fallidas): una
  /// parada saltada que luego se cerró no debe seguir marcada como saltada. Sin
  /// cambios no notifica.
  void reconcile(DriverRoute route) {
    if (state.isEmpty) return;
    final resolved = <String>{
      for (final s in route.stops)
        if (s.status != DriverRouteStopStatus.pending && state.contains(s.id))
          s.id,
    };
    if (resolved.isEmpty) return;
    state = {
      for (final id in state)
        if (!resolved.contains(id)) id,
    };
  }
}

final locallySkippedStopsProvider =
    NotifierProvider<LocallySkippedStops, Set<String>>(LocallySkippedStops.new);
