import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/export.dart';
import '../../../../core/location/gps_fix.dart';
import '../../../../core/offline/offline_queue.dart';

/// Paradas cuya llegada por GEOCERCA ya se reportó, para disparar el aviso UNA
/// sola vez por parada. Vive en la sesión (memoria): sobrevive a las
/// reconstrucciones del árbol (el mapa/tarjeta se reconstruyen con cada fix del
/// GPS) pero no hace falta persistirlo —el backend aplica "primera llegada
/// gana", así que un reenvío tras reinstalar no duplica nada—.
class ReportedArrivals extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  bool contains(String stopId) => state.contains(stopId);

  /// Marca [stopId] como ya reportado. Sin cambios no notifica.
  void mark(String stopId) {
    if (state.contains(stopId)) return;
    state = {...state, stopId};
  }
}

final reportedArrivalsProvider =
    NotifierProvider<ReportedArrivals, Set<String>>(ReportedArrivals.new);

/// Encola el reporte de llegada a [stop] (geocerca o manual). Marca la parada
/// como reportada para que el auto-reporte por geocerca no vuelva a disparar.
/// Offline-first: el tap/entrada a la geocerca no espera a la red.
Future<SubmitOutcome> submitArrival(
  WidgetRef ref, {
  required DriverRouteStop stop,
  required StopArrivedRequestSource source,
  GpsFix? fix,
  DateTime? occurredAt,
}) {
  final now = occurredAt ?? DateTime.now();
  ref.read(reportedArrivalsProvider.notifier).mark(stop.id);
  return ref
      .read(offlineQueueProvider)
      .submit(
        kind: 'markStopArrived',
        payload: <String, Object?>{
          '@shipmentId': stop.shipmentId,
          'source': source.toJson(),
          'occurred_at': now.toUtc().toIso8601String(),
          if (fix != null) 'lat': fix.lat,
          if (fix != null) 'lng': fix.lng,
          if (fix?.accuracy != null) 'accuracy_m': fix!.accuracy,
        },
        label: 'Llegué · ${stop.customerName ?? 'parada ${stop.sequence}'}',
        occurredAt: now,
      );
}

/// Reporta la llegada por GEOCERCA una sola vez: si ya se reportó para esta
/// parada, no hace nada. Fire-and-forget (no bloquea la UI del mapa).
void reportGeofenceArrivalOnce(
  WidgetRef ref, {
  required DriverRouteStop stop,
  GpsFix? fix,
}) {
  if (ref.read(reportedArrivalsProvider).contains(stop.id)) return;
  unawaited(
    submitArrival(
      ref,
      stop: stop,
      source: StopArrivedRequestSource.geofence,
      fix: fix,
    ),
  );
}
