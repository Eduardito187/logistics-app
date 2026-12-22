import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/features/service/data/service_order_data_source.dart';
import 'package:logistics_app/features/service/domain/service_checklist_item.dart';
import 'package:logistics_app/features/service/domain/service_order.dart';
import 'package:logistics_app/features/service/domain/service_order_status.dart';
import 'package:logistics_app/features/service/domain/service_order_type.dart';
import 'package:logistics_app/features/service/presentation/resolve_service_order_screen.dart';
import 'package:logistics_app/features/service/presentation/service_order_detail_screen.dart';
import 'package:logistics_app/features/service/presentation/service_orders_screen.dart';

import '../../support/screen_sizes.dart';

ServiceOrder _order({ServiceOrderStatus status = ServiceOrderStatus.onSite}) =>
    ServiceOrder(
      id: 'so-1',
      code: 'SRV-1',
      type: ServiceOrderType.install,
      customerName: 'Ana Pérez',
      address: 'Av. Siempre Viva 123, Santa Cruz',
      scheduledDate: '2026-12-22',
      window: '09:00-12:00',
      status: status,
      checklist: const [
        ServiceChecklistItem(label: 'Equipo probado', passed: true),
        ServiceChecklistItem(
          label: 'Cliente capacitado',
          passed: false,
          note: 'Falta manual',
        ),
      ],
    );

Future<void> _pump(
  WidgetTester tester, {
  required Widget child,
  List<Override> overrides = const [],
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(home: withTextScale(child)),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testOnScreens('agenda de servicio no se desborda', (tester, screen) async {
    await _pump(
      tester,
      overrides: [
        serviceOrdersProvider.overrideWith((ref) async => [_order()]),
      ],
      child: const ServiceOrdersScreen(),
    );
    expect(find.text('SRV-1'), findsOneWidget);
  });

  testOnScreens('detalle de servicio no se desborda', (tester, screen) async {
    await _pump(
      tester,
      overrides: [
        serviceOrderProvider('so-1').overrideWith((ref) async => _order()),
      ],
      child: const ServiceOrderDetailScreen(serviceOrderId: 'so-1'),
    );
    expect(find.text('Ana Pérez'), findsOneWidget);
  });

  testOnScreens('resolver orden no se desborda', (tester, screen) async {
    await _pump(tester, child: ResolveServiceOrderScreen(order: _order()));
    expect(find.text('Registrar resolución'), findsOneWidget);
  });
}
