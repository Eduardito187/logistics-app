import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/models/network_printer.dart';
import 'package:logistics_app/core/api/models/network_printer_language.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/features/settings/data/datasources/node_printers_data_source.dart';
import 'package:logistics_app/features/settings/presentation/printers_screen.dart';

import '../../support/screen_sizes.dart';

// Impresoras de la sede: lista informativa de las impresoras de red que el
// backend tiene registradas para el usuario.

NetworkPrinter _printer({
  String name = 'Zebra andén',
  String? model = 'ZD421',
  String host = '192.168.2.50',
  int port = 9100,
  NetworkPrinterLanguage language = NetworkPrinterLanguage.zpl,
  String? nodeName = 'CD Santa Cruz',
  String? location = 'Andén 3',
}) => NetworkPrinter(
  id: 'p1',
  name: name,
  model: model,
  host: host,
  port: port,
  language: language,
  nodeId: 'node-1',
  nodeName: nodeName,
  location: location,
);

class _FakeDataSource implements NodePrintersDataSource {
  _FakeDataSource(this.printers, {this.error});

  final List<NetworkPrinter> printers;
  final Object? error;

  @override
  Future<List<NetworkPrinter>> list() async {
    final e = error;
    if (e != null) throw e;
    return printers;
  }
}

Future<void> _pump(WidgetTester tester, _FakeDataSource fake) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [nodePrintersDataSourceProvider.overrideWithValue(fake)],
      child: const MaterialApp(home: PrintersScreen()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lista la impresora con host:port, modelo, sede y badge ZPL', (
    tester,
  ) async {
    await _pump(tester, _FakeDataSource([_printer()]));

    expect(find.text('Zebra andén'), findsOneWidget);
    expect(find.text('ZD421'), findsOneWidget);
    expect(find.text('192.168.2.50:9100'), findsOneWidget);
    expect(find.text('CD Santa Cruz · Andén 3'), findsOneWidget);
    expect(find.text('ZPL'), findsOneWidget);
  });

  testWidgets('una impresora no-Zebra sale como "Otro"', (tester) async {
    await _pump(
      tester,
      _FakeDataSource([
        _printer(name: 'Ricoh oficina', language: NetworkPrinterLanguage.other),
      ]),
    );

    expect(find.text('Otro'), findsOneWidget);
  });

  testWidgets('sin impresoras lo dice', (tester) async {
    await _pump(tester, _FakeDataSource(const []));

    expect(find.text('Sin impresoras'), findsOneWidget);
  });

  testWidgets('si falla la carga muestra el error', (tester) async {
    await _pump(
      tester,
      _FakeDataSource(
        const [],
        error: const ApiException(status: 500, title: 'x'),
      ),
    );

    expect(find.text('No se pudo cargar'), findsOneWidget);
  });

  testOnScreens('no se desborda en ningún tamaño', (tester, screen) async {
    await _pump(tester, _FakeDataSource([_printer()]));

    expect(tester.takeException(), isNull);
  });
}
