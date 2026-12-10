import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/models/reschedule_shipments_result.dart';
import 'package:logistics_app/core/api/models/shipments2.dart';
import 'package:logistics_app/core/api/models/skipped.dart';
import 'package:logistics_app/features/supervisor/data/repositories/shipment_actions_repository_impl.dart';
import 'package:logistics_app/features/supervisor/presentation/reschedule_screen.dart';

import '../support/fake_shipment_actions_repository.dart';
import '../../../support/screen_sizes.dart';

RescheduleShipmentsResult _preview() => RescheduleShipmentsResult(
  applied: false,
  count: 1,
  skippedCount: 1,
  shipments: [
    Shipments2(
      shipmentId: 'a',
      externalId: 'SO-10',
      customerName: 'Juan Pérez',
      status: 'PLANNED',
      currentDate: DateTime(2026, 12, 9),
    ),
  ],
  skipped: const [
    Skipped(shipmentId: 'b', externalId: 'SO-99', reason: 'closed:delivered'),
  ],
);

Future<void> _pump(
  WidgetTester tester,
  FakeShipmentActionsRepository repo,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [shipmentActionsRepositoryProvider.overrideWithValue(repo)],
      child: const MaterialApp(
        home: SupervisorRescheduleScreen(shipmentIds: ['a', 'b']),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Abre el selector de fecha y confirma la fecha inicial (hoy).
Future<void> _pickNewDate(WidgetTester tester) async {
  await tester.tap(find.text('Elegir nueva fecha'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('vista previa y luego aplicar', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final repo = FakeShipmentActionsRepository()
      ..previewResult = _preview()
      ..applyResult = const RescheduleShipmentsResult(applied: true, count: 1);
    await _pump(tester, repo);

    expect(find.text('Reprogramar envíos'), findsOneWidget);
    // Alcance por pedidos puntuales ya seleccionados.
    expect(find.text('2 pedidos seleccionados.'), findsOneWidget);

    await _pickNewDate(tester);

    // Primero la vista previa (no aplica nada todavía).
    await tester.tap(find.text('Ver vista previa'));
    await tester.pumpAndSettle();
    expect(repo.previewCalls, hasLength(1));
    expect(repo.applyCalls, isEmpty);
    expect(find.text('Se reprogramarían 1 pedido.'), findsOneWidget);
    expect(find.text('SO-10'), findsOneWidget);
    expect(find.text('Omitido'), findsOneWidget);

    // Luego aplicar.
    await tester.tap(find.text('Aplicar a 1 pedido'));
    await tester.pumpAndSettle();
    expect(repo.applyCalls, hasLength(1));
    expect(find.text('Se reprogramaron 1 pedido.'), findsOneWidget);
  });

  testWidgets('cambiar un dato invalida la vista previa', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final repo = FakeShipmentActionsRepository()..previewResult = _preview();
    await _pump(tester, repo);
    await _pickNewDate(tester);
    await tester.tap(find.text('Ver vista previa'));
    await tester.pumpAndSettle();
    expect(find.text('Se reprogramarían 1 pedido.'), findsOneWidget);

    // Cambiar el motivo borra la vista previa: vuelve el botón de previsualizar.
    await tester.enterText(find.byType(TextField), 'Camión en taller');
    await tester.pumpAndSettle();
    expect(find.text('Ver vista previa'), findsOneWidget);
    expect(find.text('Se reprogramarían 1 pedido.'), findsNothing);
  });

  testOnScreens('la pantalla de reprogramación no se desborda', (
    tester,
    screen,
  ) async {
    await _pump(
      tester,
      FakeShipmentActionsRepository()..previewResult = _preview(),
    );
    expect(find.text('Reprogramar envíos'), findsOneWidget);
  });
}
