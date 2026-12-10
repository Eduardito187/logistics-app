import 'dart:collection';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/export.dart';
import '../../domain/effective_stop_status.dart';
import '../widgets/route_points.dart';

// Se reexporta para que todo el feature siga tomando el criterio de estado
// efectivo desde este archivo (la regla vive en `domain`).
export '../../domain/effective_stop_status.dart';

/// Paradas que el chofer ya resolvió EN ESTE TELÉFONO (POD o entrega fallida
/// registrados) aunque el backend todavía no lo sepa: sin señal el registro
/// queda en la cola offline y la ruta del servidor sigue diciendo "pendiente".
/// Con esto la entrega en curso avanza igual a la siguiente parada y la lista
/// muestra el estado real (offline invisible).
///
/// Clave: id de la parada; valor: cómo se resolvió (completada o fallida).
/// Solo vive en la sesión (memoria), acotado a [maxEntries], y cada parada se
/// quita sola en cuanto el backend la devuelve resuelta ([reconcile]).
class LocallySettledStops extends Notifier<Map<String, DriverRouteStopStatus>> {
  /// Tope de entradas: una ruta urbana tiene decenas de paradas; con el tope se
  /// descartan las más viejas y la memoria queda acotada.
  static const int maxEntries = 100;

  @override
  Map<String, DriverRouteStopStatus> build() => const {};

  /// Marca [stopId] como resuelta localmente ([status] completada o fallida).
  void settle(String stopId, DriverRouteStopStatus status) {
    if (state[stopId] == status) return;
    final next = LinkedHashMap<String, DriverRouteStopStatus>.of(state)
      ..remove(stopId)
      ..[stopId] = status;
    while (next.length > maxEntries) {
      next.remove(next.keys.first);
    }
    state = Map.unmodifiable(next);
  }

  /// Quita las paradas que [route] ya trae resueltas (el backend recibió el
  /// registro): desde ahí manda el estado del servidor. Sin cambios no notifica.
  void reconcile(DriverRoute route) {
    if (state.isEmpty) return;
    final resolved = <String>{
      for (final s in route.stops)
        if (s.status != DriverRouteStopStatus.pending &&
            state.containsKey(s.id))
          s.id,
    };
    final current = route.currentStop;
    if (current != null &&
        current.status != DriverRouteStopStatus.pending &&
        state.containsKey(current.id)) {
      resolved.add(current.id);
    }
    if (resolved.isEmpty) return;
    state = Map.unmodifiable({
      for (final e in state.entries)
        if (!resolved.contains(e.key)) e.key: e.value,
    });
  }
}

final locallySettledStopsProvider =
    NotifierProvider<LocallySettledStops, Map<String, DriverRouteStopStatus>>(
      LocallySettledStops.new,
    );

/// Parada en curso: la que marca el backend (si no se resolvió ni se saltó
/// localmente) o, si no la marca, la primera pendiente en orden. Las paradas
/// SALTADAS en este teléfono ([skipped]) se difieren al final: solo se vuelven
/// "en curso" cuando ya no queda ninguna otra pendiente. `null` cuando ya no
/// quedan paradas por atender.
DriverRouteStop? currentStopOf(
  DriverRoute route, [
  Map<String, DriverRouteStopStatus> settled = const {},
  Set<String> skipped = const {},
]) {
  final current = route.currentStop;
  if (current != null &&
      !settled.containsKey(current.id) &&
      !skipped.contains(current.id)) {
    return current;
  }
  // Ordenadas una vez por ruta (memoizado): sin ordenar en cada build.
  final ordered = sortedStops(route);
  // Primera pendiente que NO se saltó.
  for (final s in ordered) {
    if (effectiveStopStatus(s, settled) == DriverRouteStopStatus.pending &&
        !skipped.contains(s.id)) {
      return s;
    }
  }
  // Solo quedan paradas saltadas: se vuelve a ellas al final de la ruta.
  for (final s in ordered) {
    if (effectiveStopStatus(s, settled) == DriverRouteStopStatus.pending) {
      return s;
    }
  }
  return null;
}

/// Primera parada PENDIENTE (para el rastreo): la en curso si sigue pendiente,
/// si no la primera pendiente en orden. Respeta lo resuelto localmente. Las
/// saltadas ([skipped]) se difieren al final (como [currentStopOf]).
DriverRouteStop? pendingStopOf(
  DriverRoute route, [
  Map<String, DriverRouteStopStatus> settled = const {},
  Set<String> skipped = const {},
]) {
  final current = route.currentStop;
  if (current != null &&
      effectiveStopStatus(current, settled) == DriverRouteStopStatus.pending &&
      !skipped.contains(current.id)) {
    return current;
  }
  final ordered = sortedStops(route);
  for (final s in ordered) {
    if (effectiveStopStatus(s, settled) == DriverRouteStopStatus.pending &&
        !skipped.contains(s.id)) {
      return s;
    }
  }
  for (final s in ordered) {
    if (effectiveStopStatus(s, settled) == DriverRouteStopStatus.pending) {
      return s;
    }
  }
  return null;
}
