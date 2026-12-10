import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:logistics_app/features/supervisor/data/repositories/shipment_actions_repository_impl.dart';
import 'package:logistics_app/features/supervisor/presentation/cod_screen.dart';

import '../support/fake_shipment_actions_repository.dart';
import '../../../support/screen_sizes.dart';

Future<void> _pump(
  WidgetTester tester,
  FakeShipmentActionsRepository repo,
) async {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () => context.push('/form'),
                child: const Text('abrir'),
              ),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/form',
        builder: (_, _) => const SupervisorCodScreen(shipmentId: 's1'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [shipmentActionsRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('fija el monto en Bs y lo convierte a centavos', (tester) async {
    final repo = FakeShipmentActionsRepository();
    await _pump(tester, repo);

    await tester.enterText(find.byType(TextField).first, '25.50');
    await tester.tap(find.text('Guardar cobro'));
    await tester.pumpAndSettle();

    expect(repo.codCalls.single.shipmentId, 's1');
    expect(repo.codCalls.single.amountCents, 2550);
    expect(repo.codCalls.single.currency, 'BOB');
    expect(find.text('abrir'), findsOneWidget);
  });

  testWidgets('monto vacío quita el cobro (sin moneda)', (tester) async {
    final repo = FakeShipmentActionsRepository();
    await _pump(tester, repo);

    await tester.tap(find.text('Guardar cobro'));
    await tester.pumpAndSettle();

    expect(repo.codCalls.single.amountCents, isNull);
    expect(repo.codCalls.single.currency, isNull);
    expect(find.text('Se quitó el cobro contra entrega.'), findsOneWidget);
  });

  testOnScreens('el formulario de cobro no se desborda', (
    tester,
    screen,
  ) async {
    await _pump(tester, FakeShipmentActionsRepository());
    expect(find.text('Guardar cobro'), findsOneWidget);
  });
}
