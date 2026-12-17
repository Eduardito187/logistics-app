import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/export.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/features/driver/presentation/resolve_failure_screen.dart';

import '../../../support/button_finders.dart';
import '../support/driver_test_support.dart';

void main() {
  testWidgets('reintentar hoy encola la resolución sin fecha y vuelve', (
    tester,
  ) async {
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    final stop = buildStop(
      shipmentId: 'ship-f',
      status: DriverRouteStopStatus.failed,
    );
    await pumpPushed(
      tester,
      child: ResolveFailureScreen(stop: stop),
      overrides: [offlineQueueProvider.overrideWithValue(queue)],
      tall: true,
    );

    await tester.tap(find.text('Reintentar hoy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Registrar resolución'));
    await tester.pumpAndSettle();

    expect(queue.kinds, ['resolveDeliveryFailure']);
    final payload = queue.submissions.single;
    expect(payload['resolution'], 'RETRY_TODAY');
    expect(payload.containsKey('target_date'), isFalse);
    // Volvió a la ruta base tras registrar.
    expect(find.text('Inicio'), findsOneWidget);
  });

  testWidgets('reprogramar exige fecha: el botón avisa qué falta (no inerte)', (
    tester,
  ) async {
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    final stop = buildStop(status: DriverRouteStopStatus.failed);
    await pumpPushed(
      tester,
      child: ResolveFailureScreen(stop: stop),
      overrides: [offlineQueueProvider.overrideWithValue(queue)],
      tall: true,
    );

    await tester.tap(find.text('Reprogramar'));
    await tester.pumpAndSettle();

    // Aparece el selector de fecha y el aviso en ámbar de que falta elegirla.
    expect(find.text('Elegir fecha'), findsOneWidget);
    expect(find.textContaining('Falta:'), findsWidgets);
    // El botón NO queda gris y mudo: es tocable (FilledButton.icon es subclase
    // privada en 3.32 → findButtonWithText).
    final button = tester.widget<FilledButton>(
      findButtonWithText<FilledButton>('Registrar resolución'),
    );
    expect(button.onPressed, isNotNull);

    // Al tocarlo sin fecha, avisa qué falta y NO encola nada.
    await tester.tap(find.text('Registrar resolución'));
    await tester.pumpAndSettle();
    expect(queue.submissions, isEmpty);
  });
}
