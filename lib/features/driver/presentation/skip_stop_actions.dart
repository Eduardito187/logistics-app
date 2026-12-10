import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/export.dart';
import '../../../core/icons/icons.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/submit_feedback.dart';
import 'controllers/locally_skipped_stops.dart';

/// Motivos frecuentes para SALTAR una parada (seguir con la siguiente y volver
/// después). `reason` viaja como texto libre al backend; `null` = sin motivo.
const List<({String code, String label})> _skipReasons = [
  (code: 'customer_absent', label: 'Cliente ausente'),
  (code: 'address_not_found', label: 'No encuentro la dirección'),
  (code: 'access_blocked', label: 'Acceso bloqueado / tráfico'),
  (code: 'customer_request', label: 'El cliente pidió más tarde'),
];

/// Nombre a mostrar de la parada (nunca un UUID).
String _stopName(DriverRouteStop stop) =>
    stop.customerName ?? 'parada ${stop.sequence}';

/// Abre una hoja para elegir el motivo (opcional) y SALTAR la parada. Offline:
/// el registro se encola y la parada queda saltada en el teléfono al instante
/// (la entrega en curso avanza a la siguiente). [onDone] se llama al terminar
/// (p. ej. para refrescar la ruta).
Future<void> showSkipStopSheet(
  BuildContext context,
  WidgetRef ref, {
  required DriverRouteStop stop,
  VoidCallback? onDone,
}) async {
  final choice = await showModalBottomSheet<({String? reason, bool go})>(
    context: context,
    showDragHandle: true,
    // isScrollControlled + scroll: con pantalla baja (o letra grande) la hoja
    // hace scroll en vez de desbordar los motivos (regla "nada cortado").
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text(
                'Saltar esta parada',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text('Seguís con la siguiente y volvés después.'),
            ),
            for (final r in _skipReasons)
              ListTile(
                minTileHeight: 56,
                title: Text(r.label),
                onTap: () =>
                    Navigator.of(context).pop((reason: r.label, go: true)),
              ),
            ListTile(
              minTileHeight: 56,
              leading: const AnimatedAppIcon(AppIcon.arrowForward),
              title: const Text('Saltar sin motivo'),
              onTap: () => Navigator.of(context).pop((reason: null, go: true)),
            ),
          ],
        ),
      ),
    ),
  );
  if (choice == null || !choice.go || !context.mounted) return;
  await _submitSkip(context, ref, stop: stop, reason: choice.reason);
  onDone?.call();
}

Future<void> _submitSkip(
  BuildContext context,
  WidgetRef ref, {
  required DriverRouteStop stop,
  String? reason,
}) async {
  final now = DateTime.now();
  final outcome = await ref
      .read(offlineQueueProvider)
      .submit(
        kind: 'skipStop',
        payload: <String, Object?>{
          '@shipmentId': stop.shipmentId,
          'occurred_at': now.toUtc().toIso8601String(),
          'reason': ?reason,
        },
        label: 'Saltar parada · ${_stopName(stop)}',
        occurredAt: now,
      );
  if (outcome != SubmitOutcome.failed) {
    // La parada queda saltada en el teléfono ya mismo (se difiere al final).
    ref.read(locallySkippedStopsProvider.notifier).skip(stop.id);
  }
  if (context.mounted) showSubmitOutcome(context, outcome);
}

/// RETOMA una parada saltada (unskip). Offline: se encola y se quita del set de
/// saltadas al instante. [onDone] se llama al terminar.
Future<void> retakeStop(
  BuildContext context,
  WidgetRef ref, {
  required DriverRouteStop stop,
  VoidCallback? onDone,
}) async {
  final now = DateTime.now();
  final outcome = await ref
      .read(offlineQueueProvider)
      .submit(
        kind: 'unskipStop',
        payload: <String, Object?>{
          '@shipmentId': stop.shipmentId,
          'occurred_at': now.toUtc().toIso8601String(),
        },
        label: 'Retomar parada · ${_stopName(stop)}',
        occurredAt: now,
      );
  if (outcome != SubmitOutcome.failed) {
    ref.read(locallySkippedStopsProvider.notifier).unskip(stop.id);
  }
  if (context.mounted) showSubmitOutcome(context, outcome);
  onDone?.call();
}
