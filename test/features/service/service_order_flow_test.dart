import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/core/media/photo_picker.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/features/service/data/service_order_data_source.dart';
import 'package:logistics_app/features/service/domain/service_checklist_item.dart';
import 'package:logistics_app/features/service/domain/service_order.dart';
import 'package:logistics_app/features/service/domain/service_order_status.dart';
import 'package:logistics_app/features/service/domain/service_order_type.dart';
import 'package:logistics_app/features/service/presentation/resolve_service_order_screen.dart';
import 'package:logistics_app/features/service/presentation/service_order_detail_screen.dart';

import '../../support/fake_photo_picker.dart';

class _FakeQueue implements OfflineQueue {
  final List<String> kinds = [];
  final List<Map<String, Object?>> payloads = [];

  @override
  Future<SubmitOutcome> submit({
    required String kind,
    required Map<String, Object?> payload,
    required String label,
    DateTime? occurredAt,
    String? idempotencyKey,
    void Function(ApiException error)? onReject,
  }) async {
    kinds.add(kind);
    payloads.add(payload);
    return SubmitOutcome.sent;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeDataSource implements ServiceOrderDataSource {
  final List<String> uploaded = [];

  @override
  Future<String> uploadPhoto({
    required String serviceOrderId,
    required String filePath,
  }) async {
    uploaded.add(filePath);
    return 'https://cdn/${uploaded.length}.png';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ServiceOrder _order({
  ServiceOrderStatus status = ServiceOrderStatus.onSite,
  List<ServiceChecklistItem> checklist = const [],
}) => ServiceOrder(
  id: 'so-1',
  code: 'SRV-1',
  type: ServiceOrderType.install,
  customerName: 'Ana Pérez',
  address: 'Calle 1',
  scheduledDate: '2026-12-22',
  window: '09:00-12:00',
  status: status,
  checklist: checklist,
);

Future<void> _pumpPushed(
  WidgetTester tester, {
  required Widget child,
  required List<Override> overrides,
}) async {
  tester.view.physicalSize = const Size(1200, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      retry: (_, _) => null,
      child: MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute<void>(builder: (_) => child)),
                child: const Text('Inicio'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Inicio'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('detalle: "marcar que llegué" encola markServiceOnSite', (
    tester,
  ) async {
    final queue = _FakeQueue();
    await _pumpPushed(
      tester,
      overrides: [
        offlineQueueProvider.overrideWithValue(queue),
        serviceOrderProvider('so-1').overrideWith(
          (ref) async => _order(status: ServiceOrderStatus.scheduled),
        ),
      ],
      child: const ServiceOrderDetailScreen(serviceOrderId: 'so-1'),
    );

    expect(find.text('SRV-1'), findsOneWidget);
    await tester.tap(find.text('Marcar que llegué'));
    await tester.pumpAndSettle();

    expect(queue.kinds, ['markServiceOnSite']);
    expect(queue.payloads.single['@serviceOrderId'], 'so-1');
  });

  testWidgets('resolver: sube fotos y encola resolveServiceOrder', (
    tester,
  ) async {
    final queue = _FakeQueue();
    final dataSource = _FakeDataSource();
    await _pumpPushed(
      tester,
      overrides: [
        offlineQueueProvider.overrideWithValue(queue),
        serviceOrderDataSourceProvider.overrideWithValue(dataSource),
        photoPickerProvider.overrideWithValue(FakePhotoPicker(['a.png']).call),
      ],
      child: ResolveServiceOrderScreen(
        order: _order(
          checklist: const [
            ServiceChecklistItem(label: 'Equipo probado', passed: false),
          ],
        ),
      ),
    );

    // Sin foto no se puede: el pie avisa qué falta.
    expect(find.textContaining('Falta:'), findsWidgets);

    await tester.tap(find.text('Tomar foto'));
    await tester.pumpAndSettle();
    // Marcar el checklist.
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Registrar resolución'));
    await tester.pumpAndSettle();

    expect(dataSource.uploaded, ['a.png']);
    expect(queue.kinds, ['resolveServiceOrder']);
    final payload = queue.payloads.single;
    expect(payload['@serviceOrderId'], 'so-1');
    expect(payload['photo_urls'], ['https://cdn/1.png']);
    final checklist = payload['checklist']! as List;
    expect(checklist.single, {'label': 'Equipo probado', 'passed': true});
  });
}
