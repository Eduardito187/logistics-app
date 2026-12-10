import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/location/location_service.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/features/driver/data/datasources/carrier_hubs_data_source.dart';
import 'package:logistics_app/features/driver/domain/carrier_hub.dart';
import 'package:logistics_app/features/driver/presentation/carrier_handoff_screen.dart';

import '../../../support/button_finders.dart';
import '../support/driver_test_support.dart';

void main() {
  testWidgets(
    'sin hubs del backend cae al ingreso manual y exige el nodo del hub',
    (tester) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      await pumpPushed(
        tester,
        child: CarrierHandoffScreen(stop: buildStop(shipmentId: 'ship-c')),
        overrides: [
          offlineQueueProvider.overrideWithValue(queue),
          locationServiceProvider.overrideWithValue(FakeLocationService()),
          // Sin hubs: la pantalla muestra el ingreso manual (sin red real).
          carrierHubsProvider(
            'ship-c',
          ).overrideWith((ref) async => const <CarrierHub>[]),
        ],
        tall: true,
      );

      expect(
        find.textContaining('NO es una entrega al cliente'),
        findsOneWidget,
      );

      // Sin nodo, no se puede registrar. (FilledButton.icon es subclase privada
      // en 3.32 → findButtonWithText, no find.byType.)
      final before = tester.widget<FilledButton>(
        findButtonWithText<FilledButton>('Entregar al transportista'),
      );
      expect(before.onPressed, isNull);

      await tester.enterText(find.byType(TextField).first, 'HUB-SCZ-01');
      await tester.pumpAndSettle();

      await tester.tap(
        findButtonWithText<FilledButton>('Entregar al transportista'),
      );
      await tester.pumpAndSettle();

      expect(queue.kinds, ['carrierHandoff']);
      final payload = queue.submissions.single;
      expect(payload['carrier_hub_node_id'], 'HUB-SCZ-01');
      expect(payload['@shipmentId'], 'ship-c');
      expect(payload.containsKey('carrier_id'), isFalse);
      // Cerró la parada y volvió a la ruta base.
      expect(find.text('Inicio'), findsOneWidget);
    },
  );

  testWidgets(
    'con hubs del backend elige del selector y autocompleta el transportista',
    (tester) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      await pumpPushed(
        tester,
        child: CarrierHandoffScreen(stop: buildStop(shipmentId: 'ship-c')),
        overrides: [
          offlineQueueProvider.overrideWithValue(queue),
          locationServiceProvider.overrideWithValue(FakeLocationService()),
          carrierHubsProvider('ship-c').overrideWith(
            (ref) async => const <CarrierHub>[
              CarrierHub(
                nodeId: 'node-abc',
                name: 'Hub Norte',
                nodeCode: 'SCZ-N',
                city: 'Santa Cruz',
                carrierId: 'carrier-1',
                carrierName: 'Transportes XYZ',
              ),
            ],
          ),
        ],
        tall: true,
      );

      // El selector aparece con el hub y el chofer no tipea el UUID.
      await tester.tap(find.byType(DropdownButtonFormField<CarrierHub>));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Hub Norte').last);
      await tester.pumpAndSettle();

      await tester.tap(
        findButtonWithText<FilledButton>('Entregar al transportista'),
      );
      await tester.pumpAndSettle();

      expect(queue.kinds, ['carrierHandoff']);
      final payload = queue.submissions.single;
      expect(payload['carrier_hub_node_id'], 'node-abc');
      // El transportista se autocompleta desde el hub elegido.
      expect(payload['carrier_id'], 'carrier-1');
      expect(find.text('Inicio'), findsOneWidget);
    },
  );
}
