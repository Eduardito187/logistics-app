import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/models/items3.dart';
import 'package:logistics_app/core/labels/label_scanner.dart';
import 'package:logistics_app/core/location/location_service.dart';
import 'package:logistics_app/core/media/photo_picker.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/core/offline/photo_upload_queue.dart';
import 'package:logistics_app/core/scanning/scanner_screen.dart';
import 'package:logistics_app/features/driver/presentation/controllers/driver_controllers.dart';
import 'package:logistics_app/features/driver/presentation/pod_screen.dart';

import '../../../support/fake_code_scanner.dart';
import '../../../support/fake_photo_picker.dart';
import '../support/driver_test_support.dart';
import '../../../support/button_finders.dart';

// Prueba de entrega (POD): producto + foto + GPS, offline-first.
//
// El escaneo del producto se inyecta con codeScannerProvider y la etiqueta se
// verifica offline con el vector Ed25519 compartido. La foto de la entrega es
// OBLIGATORIA: se inyecta con photoPickerProvider y se toma antes de registrar
// (los flujos con foto en detalle están en photo_flows_test.dart). Ya no hay
// firma del cliente (decisión del dueño): la foto es la prueba y el POD lleva
// el marcador de confirmación ENTREGA_CONFIRMADA.

/// Cola de fotos falsa: no toca disco ni red; registra lo encolado.
class _NoopPhotoUploadQueue implements PhotoUploadQueue {
  final List<({String kind, Map<String, Object?>? snapshot})> calls = [];

  @override
  Future<void> enqueue({
    required String shipmentId,
    required String filePath,
    required String kind,
    Map<String, Object?>? clientSnapshot,
  }) async {
    calls.add((kind: kind, snapshot: clientSnapshot));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Toma la foto obligatoria de la entrega.
Future<void> _takePhoto(WidgetTester tester) async {
  await tester.tap(find.text('Tomar foto'));
  await tester.pump();
}

List<Object> _overrides(
  FakeCodeScanner fake, {
  FakeOfflineQueue? queue,
  GpsFix? fix,
  // Productos esperados del envío: con `null` se simula "sin señal" (no se
  // sabe el total → no se exige, alcanza ≥1 producto). Con un set, se exige
  // escanearlos todos y se valida la pertenencia.
  Set<String>? units,
}) => [
  codeScannerProvider.overrideWithValue(fake.call),
  labelScannerProvider.overrideWithValue(vectorLabelScanner()),
  locationServiceProvider.overrideWithValue(FakeLocationService(fix: fix)),
  photoPickerProvider.overrideWithValue(FakePhotoPicker(['/tmp/pod.jpg']).call),
  photoUploadQueueProvider.overrideWithValue(_NoopPhotoUploadQueue()),
  driverShipmentUnitsProvider.overrideWith((ref, id) async {
    if (units == null) {
      throw const ApiException(status: 0, title: 'Sin conexión');
    }
    return units;
  }),
  if (queue != null) offlineQueueProvider.overrideWithValue(queue),
];

/// QR de etiqueta ABIERTA (k:0, sin firma) con un [id] y [order] cualquiera: se
/// valida por pertenencia (orden), no por firma. Sirve para probar el POD con
/// varios productos y el rechazo por orden.
String _openLabelQr(String id, {String order = 'DM-1', String sku = 'SKU-1'}) =>
    '{"v":1,"t":"PKG","k":0,"id":"$id","o":"$order","ln":1,"sku":"$sku",'
    '"u":[1,1],"pc":[1,1],"org":"CD01","dst":"C","ts":1700000000,"s":""}';

FilledButton _registerButton(WidgetTester tester) =>
    tester.widget<FilledButton>(
      findButtonWithText<FilledButton>('Registrar entrega'),
    );

void main() {
  testWidgets('render de las dos secciones y el botón avisa qué falta', (
    tester,
  ) async {
    await pumpScoped(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([])),
      tall: true,
    );

    expect(find.text('Comprobante de entrega'), findsOneWidget);
    expect(find.text('1. Productos entregados'), findsOneWidget);
    expect(find.text('2. Foto de entrega (obligatoria)'), findsOneWidget);
    // Ya no hay sección de firma/confirmación del cliente.
    expect(find.text('Firma del cliente'), findsNothing);
    expect(find.text('Escaneá cada producto a entregar.'), findsOneWidget);
    // El botón YA NO queda gris y mudo: es tocable y muestra qué falta.
    expect(_registerButton(tester).onPressed, isNotNull);
    expect(find.textContaining('Falta:'), findsWidgets);
  });

  testWidgets('al entrar calienta el GPS sin esperarlo', (tester) async {
    final location = FakeLocationService();
    await pumpScoped(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: [
        locationServiceProvider.overrideWithValue(location),
        driverShipmentUnitsProvider.overrideWith((ref, id) async => const {}),
      ],
      tall: true,
    );

    expect(location.prefetchCount, 1);
  });

  testWidgets('no hay firma ni "QR del cliente" en el POD', (tester) async {
    await pumpScoped(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([])),
      tall: true,
    );

    // La firma se quitó (decisión del dueño); tampoco hay "QR del cliente".
    expect(find.text('Firma del cliente'), findsNothing);
    expect(find.text('Pedile al cliente que firme.'), findsNothing);
    expect(find.text('Escanear QR del cliente'), findsNothing);
  });

  testWidgets(
    'camino feliz: escanea producto, saca la foto, registra el POD y vuelve',
    (tester) async {
      final fake = FakeCodeScanner([validLabelQr()]);
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      await pumpPushed(
        tester,
        child: PodScreen(stop: buildStop(shipmentId: 'ship-9')),
        overrides: _overrides(
          fake,
          queue: queue,
          fix: const GpsFix(lat: -17.78, lng: -63.18),
        ),
        tall: true,
      );

      await tester.tap(find.text('Escanear producto'));
      await tester.pumpAndSettle();
      expect(find.text(vectorUnitId), findsOneWidget);
      expect(find.text('Escanear siguiente'), findsOneWidget);
      expect(fake.requestedTitles, ['Escanear producto']);
      expect(find.byType(ScannerScreen), findsNothing);

      // Sin la foto (obligatoria) el botón avisa qué falta; no queda inerte.
      expect(find.textContaining('Falta:'), findsWidgets);
      await _takePhoto(tester);
      expect(_registerButton(tester).onPressed, isNotNull);
      await tester.tap(find.text('Registrar entrega'));
      await tester.pumpAndSettle();

      expect(queue.lastKind, 'recordProofOfDelivery');
      final payload = queue.submissions.single;
      expect(payload['shipment_id'], 'ship-9');
      expect(payload['unit_id'], vectorUnitId);
      expect(payload['confirmation'], 'ENTREGA_CONFIRMADA');
      expect(payload['lat'], -17.78);
      expect(payload['lng'], -63.18);
      // Foto obligatoria, se sube aparte por su cola y el backend la liga al
      // envío (opción A). El POD NO manda una ruta inventada: `'pendiente'`
      // hacía que el backend lo rechazara con 422. photo_path viaja en null.
      expect(payload['photo_path'], isNull);

      // Feedback y regreso a la pantalla anterior.
      expect(find.text('Registrado.'), findsOneWidget);
      expect(find.byType(PodScreen), findsNothing);
      expect(find.text('Inicio'), findsOneWidget);
    },
  );

  testWidgets(
    'pedido de N productos: exige escanear TODOS y manda un POD por producto',
    (tester) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      // Envío de 2 productos; etiquetas ABIERTAS (k:0) con ids distintos.
      final fake = FakeCodeScanner([
        _openLabelQr('UNIT-A'),
        _openLabelQr('UNIT-B'),
      ]);
      await pumpPushed(
        tester,
        child: PodScreen(stop: buildStop(shipmentId: 'ship-2u')),
        overrides: _overrides(fake, queue: queue, units: {'UNIT-A', 'UNIT-B'}),
        tall: true,
      );
      await tester.pumpAndSettle();

      // Arranca pidiendo los 2 productos.
      expect(find.text('Escaneá los 2 productos del pedido.'), findsOneWidget);

      // Primer producto: progreso 1 de 2, pero aún NO se puede cerrar (falta
      // uno).
      await tester.tap(find.text('Escanear producto'));
      await tester.pumpAndSettle();
      expect(find.text('Escaneados 1 de 2'), findsOneWidget);
      expect(find.text('UNIT-A'), findsOneWidget);
      await _takePhoto(tester);
      expect(
        find.textContaining('Falta:'),
        findsWidgets,
        reason: 'con 1 de 2 productos todavía falta algo para registrar',
      );

      // Segundo producto: 2 de 2 → ya se puede registrar.
      await tester.tap(find.text('Escanear siguiente'));
      await tester.pumpAndSettle();
      expect(find.text('Escaneados 2 de 2'), findsOneWidget);
      expect(find.text('UNIT-B'), findsOneWidget);
      expect(_registerButton(tester).onPressed, isNotNull);

      await tester.tap(find.text('Registrar entrega'));
      await tester.pumpAndSettle();

      // Un POD por producto: 2 envíos, uno por cada unit_id.
      expect(queue.submissions, hasLength(2));
      expect(
        queue.submissions.map((p) => p['unit_id']),
        containsAll(<String>['UNIT-A', 'UNIT-B']),
      );
      expect(find.byType(PodScreen), findsNothing);
    },
  );

  testWidgets('el total de productos sale de unit_ids, no de la cantidad', (
    tester,
  ) async {
    // La cantidad de los ÍTEMS no es la cantidad de productos etiquetados: un
    // ítem con quantity 3 puede salir en 2 etiquetas. Manda `unit_ids` de la
    // parada.
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    await pumpPushed(
      tester,
      child: PodScreen(
        stop: buildStop(
          items: const [Items3(sku: 'A', name: 'A', quantity: 3)],
          unitIds: const ['u-1', 'u-2'],
        ),
      ),
      overrides: _overrides(FakeCodeScanner([]), queue: queue),
      tall: true,
    );
    await tester.pumpAndSettle();

    // 2 productos (unit_ids), no 3 (quantity).
    expect(find.text('Escaneá los 2 productos del pedido.'), findsOneWidget);
  });

  testWidgets('limita el escaneo al total del pedido (stop.items)', (
    tester,
  ) async {
    // El total sale de los ítems de la parada (siempre viene en la ruta):
    // 2 productos → no se puede escanear un 3º.
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    final fake = FakeCodeScanner([
      _openLabelQr('U-1'),
      _openLabelQr('U-2'),
      _openLabelQr('U-3'),
    ]);
    await pumpPushed(
      tester,
      child: PodScreen(
        stop: buildStop(
          items: const [
            Items3(sku: 'A', name: 'A', quantity: 1),
            Items3(sku: 'B', name: 'B', quantity: 1),
          ],
        ),
      ),
      overrides: _overrides(fake, queue: queue),
      tall: true,
    );
    await tester.pumpAndSettle();
    expect(find.text('Escaneá los 2 productos del pedido.'), findsOneWidget);

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();
    expect(find.text('Escaneados 1 de 2'), findsOneWidget);

    await tester.tap(find.text('Escanear siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('Escaneados 2 de 2'), findsOneWidget);

    // Alcanzado el total del pedido: NO se puede escanear más (botón off).
    final scanBtn = tester.widget<OutlinedButton>(
      findButtonWithText<OutlinedButton>('Escanear siguiente'),
    );
    expect(scanBtn.onPressed, isNull);
  });

  testWidgets(
    'total DESCONOCIDO (backend sin productos): deja seguir escaneando el 2º',
    (tester) async {
      // Regresión: un pedido de 2 productos cuando el backend NO expone
      // cuántos productos son (lista vacía). Antes "Escanear siguiente" se
      // deshabilitaba tras el 1º y no se podía escanear el 2º.
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      final fake = FakeCodeScanner([_openLabelQr('U-1'), _openLabelQr('U-2')]);
      await pumpPushed(
        tester,
        child: PodScreen(stop: buildStop(shipmentId: 'ship-nuc')),
        // units: null → total desconocido.
        overrides: _overrides(fake, queue: queue),
        tall: true,
      );
      await tester.pumpAndSettle();
      expect(find.text('Escaneá cada producto a entregar.'), findsOneWidget);

      await tester.tap(find.text('Escanear producto'));
      await tester.pumpAndSettle();
      expect(find.text('Escaneados: 1'), findsOneWidget);
      // Con total desconocido, "Escanear siguiente" DEBE seguir habilitado.
      final scanBtn = tester.widget<OutlinedButton>(
        findButtonWithText<OutlinedButton>('Escanear siguiente'),
      );
      expect(scanBtn.onPressed, isNotNull);

      await tester.tap(find.text('Escanear siguiente'));
      await tester.pumpAndSettle();
      expect(find.text('Escaneados: 2'), findsOneWidget);
      expect(find.text('U-2'), findsOneWidget);

      await _takePhoto(tester);
      await tester.tap(find.text('Registrar entrega'));
      await tester.pumpAndSettle();
      expect(queue.submissions, hasLength(2));
    },
  );

  testWidgets(
    'no cierra un pedido que no corresponde: rechaza el producto de OTRA orden',
    (tester) async {
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      final fake = FakeCodeScanner([
        _openLabelQr('U-OTRA', order: 'OTRA-ORDEN'),
        _openLabelQr('U-OK', order: 'DM-1'),
      ]);
      await pumpPushed(
        tester,
        child: PodScreen(stop: buildStop(orderReference: 'DM-1')),
        overrides: _overrides(fake, queue: queue),
        tall: true,
      );
      await tester.pumpAndSettle();

      // Producto de OTRA orden → se rechaza con aviso y NO se agrega.
      await tester.tap(find.text('Escanear producto'));
      await tester.pumpAndSettle();
      expect(find.textContaining('otro pedido'), findsOneWidget);
      expect(find.text('U-OTRA'), findsNothing);

      // Producto de la orden correcta → se acepta.
      await tester.tap(find.text('Escanear producto'));
      await tester.pumpAndSettle();
      expect(find.text('U-OK'), findsOneWidget);
      expect(find.text('Escaneados: 1'), findsOneWidget);
    },
  );

  testWidgets('etiqueta DUPLICADA del mismo SKU no cuenta como otra entrega', (
    tester,
  ) async {
    // Pedido de 2 productos DISTINTOS (SKU-1 y SKU-2, 1 c/u). Por una
    // re-emisión quedaron 2 etiquetas del MISMO SKU-1 (ids distintos). Escanear
    // las dos de SKU-1 NO puede contar como 2 entregas: la 2ª se rechaza por
    // duplicada aunque el total del pedido (2) no se haya alcanzado.
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    final fake = FakeCodeScanner([
      _openLabelQr('A1', order: 'DM-1', sku: 'SKU-1'),
      _openLabelQr('A2', order: 'DM-1', sku: 'SKU-1'), // duplicada
      _openLabelQr('B1', order: 'DM-1', sku: 'SKU-2'),
    ]);
    await pumpPushed(
      tester,
      child: PodScreen(
        stop: buildStop(
          orderReference: 'DM-1',
          items: const [
            Items3(sku: 'SKU-1', name: 'Colchón', quantity: 1),
            Items3(sku: 'SKU-2', name: 'Base', quantity: 1),
          ],
        ),
      ),
      overrides: _overrides(fake, queue: queue),
      tall: true,
    );
    await tester.pumpAndSettle();

    // 1er escaneo: SKU-1 → 1 de 2.
    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();
    expect(find.text('Escaneados 1 de 2'), findsOneWidget);

    // 2º escaneo: OTRA etiqueta del MISMO SKU-1 → rechazada (duplicada); sigue
    // 1 de 2 y no se agrega el segundo id.
    await tester.tap(find.text('Escanear siguiente'));
    await tester.pumpAndSettle();
    expect(find.textContaining('duplicada'), findsOneWidget);
    expect(find.text('Escaneados 1 de 2'), findsOneWidget);
    expect(find.text('A2'), findsNothing);

    // 3er escaneo: SKU-2 (el producto que falta) → aceptado, 2 de 2.
    await tester.tap(find.text('Escanear siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('Escaneados 2 de 2'), findsOneWidget);
  });

  testWidgets(
    'unidades DUPLICADAS en unit_ids: el total se acota a la cantidad del pedido',
    (tester) async {
      // El backend trajo 2 unit_ids para un pedido de 1 solo producto (duplicado
      // por una re-emisión). El total NO debe ser 2: se acota a la cantidad real
      // del pedido (1 de SKU-1), así una etiqueta duplicada no suma de más.
      final queue = FakeOfflineQueue(SubmitOutcome.sent);
      await pumpPushed(
        tester,
        child: PodScreen(
          stop: buildStop(
            orderReference: 'DM-1',
            items: const [Items3(sku: 'SKU-1', name: 'Colchón', quantity: 1)],
            unitIds: const ['u-1', 'u-2'], // 2 duplicados para 1 producto real
          ),
        ),
        overrides: _overrides(FakeCodeScanner([]), queue: queue),
        tall: true,
      );
      await tester.pumpAndSettle();

      // Total acotado a 1 (min(unit_ids=2, cantidad=1)), no 2.
      expect(find.text('Escaneá los 1 productos del pedido.'), findsOneWidget);
    },
  );

  testWidgets('COD: captura método y monto; el POD lleva payment', (
    tester,
  ) async {
    final fake = FakeCodeScanner([validLabelQr()]);
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    await pumpPushed(
      tester,
      child: PodScreen(stop: buildStop(shipmentId: 'ship-cod')),
      overrides: _overrides(
        fake,
        queue: queue,
        fix: const GpsFix(lat: -17.78, lng: -63.18),
      ),
      tall: true,
    );

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();
    await _takePhoto(tester);

    // Los pasos opcionales (documento + cobro) arrancan plegados: se despliegan.
    await tester.tap(find.text('Agregar documento o cobro'));
    await tester.pumpAndSettle();
    // Sección COD opt-in: se activa el cobro contra entrega.
    expect(find.text('Cobro contra entrega (opcional)'), findsOneWidget);
    await tester.tap(find.text('Esta entrega cobra contra entrega'));
    await tester.pumpAndSettle();

    // Con COD marcado pero sin monto, el botón avisa que falta el monto.
    expect(find.textContaining('Falta: el monto cobrado'), findsOneWidget);
    expect(_registerButton(tester).onPressed, isNotNull);

    await tester.enterText(find.byType(TextField), '150.00');
    await tester.pumpAndSettle();
    expect(_registerButton(tester).onPressed, isNotNull);

    await tester.tap(find.text('Registrar entrega'));
    await tester.pumpAndSettle();

    final payload = queue.submissions.single;
    expect(payload['payment'], {
      'method': 'cash',
      'amount_cents': 15000,
      'currency': 'BOB',
    });
  });

  testWidgets('sin COD el POD NO lleva payment', (tester) async {
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    await pumpPushed(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([validLabelQr()]), queue: queue),
      tall: true,
    );

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();
    await _takePhoto(tester);
    await tester.tap(find.text('Registrar entrega'));
    await tester.pumpAndSettle();

    expect(queue.submissions.single.containsKey('payment'), isFalse);
  });

  testWidgets('sin red: queda en cola, avisa y también vuelve', (tester) async {
    final queue = FakeOfflineQueue(SubmitOutcome.queued);
    await pumpPushed(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([validLabelQr()]), queue: queue),
      tall: true,
    );

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();
    await _takePhoto(tester);
    await tester.tap(find.text('Registrar entrega'));
    await tester.pumpAndSettle();

    final payload = queue.submissions.single;
    expect(payload['confirmation'], 'ENTREGA_CONFIRMADA');
    // Sin fix GPS se registra igual (offline-first) con 0,0.
    expect(payload['lat'], 0);
    expect(payload['lng'], 0);
    expect(find.text('Registrado.'), findsOneWidget);
    expect(find.byType(PodScreen), findsNothing);
  });

  testWidgets('si el registro falla avisa y se queda en la pantalla', (
    tester,
  ) async {
    final queue = FakeOfflineQueue(SubmitOutcome.failed);
    await pumpPushed(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([validLabelQr()]), queue: queue),
      tall: true,
    );

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();
    await _takePhoto(tester);
    await tester.tap(find.text('Registrar entrega'));
    await tester.pumpAndSettle();

    expect(queue.submissions, hasLength(1));
    expect(
      find.text('No se pudo registrar. Intentá de nuevo.'),
      findsOneWidget,
    );
    expect(find.byType(PodScreen), findsOneWidget);
    // El botón vuelve a quedar habilitado para reintentar.
    expect(_registerButton(tester).onPressed, isNotNull);
  });

  testWidgets('cancelar el escaneo del producto no cambia nada ni envía', (
    tester,
  ) async {
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    await pumpScoped(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([null]), queue: queue),
      tall: true,
    );

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();

    expect(find.text('Escaneá cada producto a entregar.'), findsOneWidget);
    expect(find.textContaining('No pude leer el código'), findsNothing);
    expect(find.textContaining('Falta:'), findsWidgets);
    expect(queue.submissions, isEmpty);
  });

  testWidgets('etiqueta con firma inválida: avisa y no toma el producto', (
    tester,
  ) async {
    final queue = FakeOfflineQueue(SubmitOutcome.sent);
    await pumpScoped(
      tester,
      child: PodScreen(stop: buildStop()),
      overrides: _overrides(FakeCodeScanner([tamperedLabelQr()]), queue: queue),
      tall: true,
    );

    await tester.tap(find.text('Escanear producto'));
    await tester.pumpAndSettle();

    expect(find.textContaining('No pude leer el código'), findsOneWidget);
    expect(find.text('Escaneá cada producto a entregar.'), findsOneWidget);
    expect(find.textContaining('Falta:'), findsWidgets);
    expect(queue.submissions, isEmpty);
  });

}
