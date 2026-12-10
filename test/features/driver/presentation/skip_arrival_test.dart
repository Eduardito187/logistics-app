import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/export.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/features/driver/presentation/controllers/arrival_reporter.dart';
import 'package:logistics_app/features/driver/presentation/controllers/locally_settled_stops.dart';
import 'package:logistics_app/features/driver/presentation/controllers/locally_skipped_stops.dart';
import 'package:logistics_app/features/driver/presentation/skip_stop_actions.dart';

import '../support/driver_test_support.dart';

void main() {
  group('currentStopOf: paradas saltadas se difieren al final', () {
    final route = buildRoute(
      totalStops: 2,
      completedStops: 0,
      stopsRemaining: 2,
      stops: [
        buildStop(id: 'stop-a', shipmentId: 'ship-a', sequence: 1),
        buildStop(id: 'stop-b', shipmentId: 'ship-b', sequence: 2),
      ],
    );

    test('sin saltadas devuelve la primera en orden', () {
      expect(currentStopOf(route)!.id, 'stop-a');
    });

    test('al saltar la primera, la en curso pasa a la siguiente', () {
      expect(currentStopOf(route, const {}, {'stop-a'})!.id, 'stop-b');
    });

    test('si todas están saltadas, se vuelve a la primera (al final)', () {
      expect(
        currentStopOf(route, const {}, {'stop-a', 'stop-b'})!.id,
        'stop-a',
      );
    });

    test('pendingStopOf (rastreo) también difiere las saltadas', () {
      expect(pendingStopOf(route, const {}, {'stop-a'})!.id, 'stop-b');
    });
  });

  group('LocallySkippedStops', () {
    test('skip/unskip agregan y quitan del set', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(locallySkippedStopsProvider.notifier);

      notifier.skip('stop-a');
      expect(container.read(locallySkippedStopsProvider), {'stop-a'});

      notifier.unskip('stop-a');
      expect(container.read(locallySkippedStopsProvider), isEmpty);
    });

    test('reconcile quita las paradas que el backend ya resolvió', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(locallySkippedStopsProvider.notifier);
      notifier.skip('stop-a');
      notifier.skip('stop-b');

      notifier.reconcile(
        buildRoute(
          stops: [
            buildStop(id: 'stop-a', status: DriverRouteStopStatus.completed),
            buildStop(id: 'stop-b', status: DriverRouteStopStatus.pending),
          ],
        ),
      );

      // stop-a quedó entregada → ya no se cuenta como saltada; stop-b sigue.
      expect(container.read(locallySkippedStopsProvider), {'stop-b'});
    });
  });

  group('ReportedArrivals (dedup de la llegada por geocerca)', () {
    testWidgets('reportGeofenceArrivalOnce dispara UNA sola vez', (
      tester,
    ) async {
      final queue = FakeOfflineQueue(SubmitOutcome.queued);
      final stop = buildStop(shipmentId: 'ship-geo');
      await pumpScoped(
        tester,
        overrides: [offlineQueueProvider.overrideWithValue(queue)],
        child: Consumer(
          builder: (context, ref, _) => ElevatedButton(
            onPressed: () => reportGeofenceArrivalOnce(ref, stop: stop),
            child: const Text('geo'),
          ),
        ),
      );

      await tester.tap(find.text('geo'));
      await tester.pump();
      await tester.tap(find.text('geo'));
      await tester.pump();

      expect(queue.kinds, ['markStopArrived']);
      expect(queue.submissions.single['source'], 'geofence');
      expect(queue.submissions.single['@shipmentId'], 'ship-geo');
    });

    testWidgets('submitArrival manual manda source=manual', (tester) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      final stop = buildStop(shipmentId: 'ship-man');
      await pumpScoped(
        tester,
        overrides: [offlineQueueProvider.overrideWithValue(queue)],
        child: Consumer(
          builder: (context, ref, _) => ElevatedButton(
            onPressed: () => submitArrival(
              ref,
              stop: stop,
              source: StopArrivedRequestSource.manual,
            ),
            child: const Text('llegue'),
          ),
        ),
      );

      await tester.tap(find.text('llegue'));
      await tester.pump();

      expect(queue.submissions.single['source'], 'manual');
    });
  });

  group('showSkipStopSheet', () {
    testWidgets('saltar con motivo encola y marca la parada localmente', (
      tester,
    ) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      final stop = buildStop(id: 'stop-x', shipmentId: 'ship-x');
      late WidgetRef capturedRef;
      await pumpScoped(
        tester,
        overrides: [offlineQueueProvider.overrideWithValue(queue)],
        // Scaffold: showSubmitOutcome muestra un SnackBar y el ScaffoldMessenger
        // exige un Scaffold descendiente (en producción lo da la pantalla).
        child: Scaffold(
          body: Consumer(
            builder: (context, ref, _) {
              capturedRef = ref;
              return ElevatedButton(
                onPressed: () => showSkipStopSheet(context, ref, stop: stop),
                child: const Text('abrir'),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('abrir'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cliente ausente'));
      await tester.pumpAndSettle();

      expect(queue.kinds, ['skipStop']);
      expect(queue.submissions.single['reason'], 'Cliente ausente');
      expect(queue.submissions.single['@shipmentId'], 'ship-x');
      expect(
        capturedRef.read(locallySkippedStopsProvider).contains('stop-x'),
        isTrue,
      );
    });

    testWidgets('retakeStop encola unskip y quita la parada del set', (
      tester,
    ) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      final stop = buildStop(id: 'stop-y', shipmentId: 'ship-y');
      late WidgetRef capturedRef;
      await pumpScoped(
        tester,
        overrides: [offlineQueueProvider.overrideWithValue(queue)],
        child: Scaffold(
          body: Consumer(
            builder: (context, ref, _) {
              capturedRef = ref;
              return ElevatedButton(
                onPressed: () {
                  ref.read(locallySkippedStopsProvider.notifier).skip('stop-y');
                  retakeStop(context, ref, stop: stop);
                },
                child: const Text('retomar'),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('retomar'));
      await tester.pump();

      expect(queue.kinds, ['unskipStop']);
      expect(
        capturedRef.read(locallySkippedStopsProvider).contains('stop-y'),
        isFalse,
      );
    });
  });
}
