import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/features/supervisor/data/repositories/shipment_actions_repository_impl.dart';
import 'package:logistics_app/features/supervisor/domain/service_level.dart';
import 'package:logistics_app/features/supervisor/presentation/service_level_screen.dart';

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
        builder: (_, _) => const SupervisorServiceLevelScreen(shipmentId: 's1'),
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
  testWidgets('elige nivel, fija SLA y guarda; vuelve atrás', (tester) async {
    final repo = FakeShipmentActionsRepository();
    await _pump(tester, repo);

    // "Nivel de servicio" está en el título Y en la etiqueta del dropdown;
    // apunto al AppBar para confirmar que la pantalla se abrió.
    expect(find.widgetWithText(AppBar, 'Nivel de servicio'), findsOneWidget);

    await tester.tap(find.text('Estándar').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Exprés').last);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '30');
    await tester.tap(find.text('Guardar nivel'));
    await tester.pumpAndSettle();

    expect(repo.serviceLevelCalls.single.shipmentId, 's1');
    expect(repo.serviceLevelCalls.single.level, ServiceLevel.express);
    expect(repo.serviceLevelCalls.single.sla, 30);
    // Al guardar vuelve a la pantalla anterior.
    expect(find.text('abrir'), findsOneWidget);
  });

  testWidgets('un error del backend se muestra y no cierra la pantalla', (
    tester,
  ) async {
    final repo = FakeShipmentActionsRepository()
      ..serviceLevelError = const ApiException(
        status: 403,
        title: 'Sin permiso',
        code: null,
      );
    await _pump(tester, repo);

    await tester.tap(find.text('Guardar nivel'));
    await tester.pumpAndSettle();

    expect(find.text('No tenés permiso para esta acción.'), findsOneWidget);
    // Sigue en el formulario.
    expect(find.widgetWithText(AppBar, 'Nivel de servicio'), findsOneWidget);
  });

  testOnScreens('el formulario de nivel no se desborda', (
    tester,
    screen,
  ) async {
    await _pump(tester, FakeShipmentActionsRepository());
    expect(find.text('Guardar nivel'), findsOneWidget);
  });
}
