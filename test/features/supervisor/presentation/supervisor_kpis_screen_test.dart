import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/features/supervisor/domain/daily_board.dart';
import 'package:logistics_app/features/supervisor/presentation/controllers/kpis_controllers.dart';
import 'package:logistics_app/features/supervisor/presentation/supervisor_kpis_screen.dart';

import '../support/shipment_actions_fixtures.dart';
import '../../../support/screen_sizes.dart';

// Tablero de KPIs del día. Se override el provider agregado (dailyBoardProvider)
// con datos de ejemplo para renderizar sin tocar la red.

Future<void> _pump(
  WidgetTester tester,
  Future<DailyBoard> Function() load,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [dailyBoardProvider.overrideWith((ref) => load())],
      child: const MaterialApp(home: SupervisorKpisScreen()),
    ),
  );
  await tester.pumpAndSettle();
}

DailyBoard _board() =>
    DailyBoard(kpis: dailyKpis(), summary: shipmentSummary());

void main() {
  testWidgets('con datos muestra KPIs, resumen y desgloses', (tester) async {
    // El cuerpo es un ListView perezoso: con el viewport de prueba por defecto
    // (600 px) el "Resumen de envíos" y los desgloses quedan bajo el pliegue y
    // no se construyen. Viewport alto para que todo el tablero se renderice.
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _pump(tester, () async => _board());

    expect(find.text('KPIs del día'), findsOneWidget);
    // KPIs operativos.
    expect(find.text('Entregadas'), findsOneWidget);
    expect(find.text('14'), findsWidgets);
    expect(find.text('A tiempo'), findsOneWidget);
    expect(find.text('85 %'), findsOneWidget); // on_time_rate 0.85
    expect(find.text('90 %'), findsOneWidget); // first_attempt 0.9
    expect(find.text('240 km'), findsOneWidget);
    // Resumen de envíos.
    expect(find.text('Rutas en curso'), findsOneWidget);
    // Desglose de fallidas por motivo (slug → legible).
    expect(find.text('Fallidas por motivo'), findsOneWidget);
    expect(find.text('Cliente ausente'), findsOneWidget);
    // Desglose por estado (solo los no cero).
    expect(find.text('Envíos por estado'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);
  });

  testWidgets('en error muestra el estado vacío con reintento', (tester) async {
    const error = ApiException(status: 403, title: 'Sin permiso');
    await _pump(tester, () async => throw error);

    expect(find.text('No se pudo cargar'), findsOneWidget);
    expect(find.text(error.message), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);
  });

  testOnScreens('el tablero de KPIs no se desborda', (tester, screen) async {
    await _pump(tester, () async => _board());
    expect(find.text('KPIs del día'), findsOneWidget);
  });
}
