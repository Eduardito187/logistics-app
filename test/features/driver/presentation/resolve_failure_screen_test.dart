import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/export.dart';
import 'package:logistics_app/core/catalog/failure_reason_option.dart';
import 'package:logistics_app/core/catalog/failure_reasons_repository.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/features/driver/presentation/controllers/driver_controllers.dart';
import 'package:logistics_app/features/driver/presentation/resolve_failure_screen.dart';

import '../../../support/button_finders.dart';
import '../support/driver_test_support.dart';

/// Overrides para que la pantalla sea hermética: catálogo de motivos y estado
/// de la entrega controlados (sin red). Por defecto, un motivo sin
/// restricciones (todas las resoluciones) y sin preselección.
List<Object> _overrides({
  required FakeOfflineQueue queue,
  String shipmentId = 'ship-1',
  List<FailureReasonOption> catalog = kDefaultFailureReasons,
  FailureReason? failureReason,
}) => [
  offlineQueueProvider.overrideWithValue(queue),
  activeFailureReasonsProvider.overrideWith((ref) async => catalog),
  deliveryStateProvider(shipmentId).overrideWith(
    (ref) async =>
        buildDelivery(shipmentId: shipmentId, failureReason: failureReason),
  ),
];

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
      overrides: _overrides(queue: queue, shipmentId: 'ship-f'),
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
      overrides: _overrides(queue: queue),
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

  testWidgets(
    'el motivo acota las resoluciones y preselecciona la del backend',
    (tester) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      // Motivo "dañado": el backend solo permite reintentar hoy o devolver a
      // depósito (sin reprogramar) y preselecciona devolver a depósito.
      final catalog = [
        const FailureReasonOption(
          code: 'DAMAGED',
          label: 'Producto dañado',
          allowedResolutions: ['RETRY_TODAY', 'RETURN_TO_WAREHOUSE'],
          defaultResolution: 'RETURN_TO_WAREHOUSE',
        ),
      ];
      final stop = buildStop(
        shipmentId: 'ship-d',
        status: DriverRouteStopStatus.failed,
      );
      await pumpPushed(
        tester,
        child: ResolveFailureScreen(stop: stop),
        overrides: _overrides(
          queue: queue,
          shipmentId: 'ship-d',
          catalog: catalog,
          failureReason: FailureReason.damaged,
        ),
        tall: true,
      );

      // "Reprogramar" no está entre las permitidas: no se ofrece.
      expect(find.text('Reprogramar'), findsNothing);
      expect(find.text('Reintentar hoy'), findsOneWidget);
      expect(find.text('Devolver a depósito'), findsOneWidget);

      // La resolución por defecto del backend ya viene elegida: se puede
      // registrar sin tocar nada.
      final button = tester.widget<FilledButton>(
        findButtonWithText<FilledButton>('Registrar resolución'),
      );
      expect(button.onPressed, isNotNull);
      await tester.tap(find.text('Registrar resolución'));
      await tester.pumpAndSettle();

      expect(queue.kinds, ['resolveDeliveryFailure']);
      expect(queue.submissions.single['resolution'], 'RETURN_TO_WAREHOUSE');
    },
  );
}
