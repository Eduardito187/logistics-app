import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/auth/user_role.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/core/scanning/scanner_screen.dart';
import 'package:logistics_app/features/warehouse/data/warehouse_locations_data_source.dart';
import 'package:logistics_app/features/warehouse/domain/warehouse_location.dart';
import 'package:logistics_app/features/warehouse/domain/warehouse_query.dart';
import 'package:logistics_app/features/warehouse/presentation/sku_location_screen.dart';
import 'package:logistics_app/features/warehouse/presentation/warehouse_routes.dart';

import '../../support/fake_code_scanner.dart';
import '../../support/screen_sizes.dart';

// Buscador de ubicación por SKU (bodega): el preparador escribe o escanea un
// SKU y ve en qué parte de la bodega está el producto y cuánto hay.

WarehouseLocation _location({
  String code = 'A-01-03-B',
  String sku = 'COL-QUEEN',
  int quantity = 7,
  String? pathLabel = 'A · 01 · 03 · B',
}) => WarehouseLocation(
  locationId: 'loc-1',
  code: code,
  sku: sku,
  quantity: quantity,
  pathLabel: pathLabel,
  zone: 'A',
  aisle: '01',
  rack: '03',
  bin: 'B',
);

class _FakeDataSource implements WarehouseLocationsDataSource {
  _FakeDataSource(this.results, {this.error});

  final List<WarehouseLocation> results;
  final Object? error;
  final List<WarehouseQuery> queries = [];

  @override
  Future<List<WarehouseLocation>> search(WarehouseQuery query) async {
    queries.add(query);
    final e = error;
    if (e != null) throw e;
    return results;
  }
}

Future<void> _pump(
  WidgetTester tester,
  _FakeDataSource fake, {
  String? initialSku,
  FakeCodeScanner? scanner,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        warehouseLocationsDataSourceProvider.overrideWithValue(fake),
        if (scanner != null)
          codeScannerProvider.overrideWithValue(scanner.call),
      ],
      child: MaterialApp(home: SkuLocationScreen(initialSku: initialSku)),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('es tarea del chofer (absorbió al preparador), supervisor y admin', () {
    expect(warehouseTasks.single.roles, {
      UserRole.driver,
      UserRole.supervisor,
      UserRole.admin,
    });
  });

  testWidgets('al abrir invita a buscar', (tester) async {
    await _pump(tester, _FakeDataSource(const []));

    expect(find.text('Buscá un producto'), findsOneWidget);
  });

  testWidgets('muestra la guía legible, el stock y el código', (tester) async {
    final fake = _FakeDataSource([_location()]);
    await _pump(tester, fake);

    await tester.enterText(find.byType(TextField), 'COL-QUEEN');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(fake.queries.single.sku, 'COL-QUEEN');
    expect(find.text('A · 01 · 03 · B'), findsOneWidget);
    expect(find.text('7 en stock'), findsOneWidget);
    expect(find.text('SKU COL-QUEEN'), findsOneWidget);
    expect(find.text('Ubicación A-01-03-B'), findsOneWidget);
  });

  testWidgets('sin pathLabel arma la guía con zona/pasillo/rack/casillero', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeDataSource([_location(pathLabel: null)]),
      initialSku: 'COL-QUEEN',
    );

    expect(find.text('A · 01 · 03 · B'), findsOneWidget);
  });

  testWidgets('sin resultados lo dice', (tester) async {
    await _pump(tester, _FakeDataSource(const []), initialSku: 'NADA');

    expect(find.text('Sin ubicaciones'), findsOneWidget);
  });

  testWidgets('si falla la consulta muestra el error', (tester) async {
    await _pump(
      tester,
      _FakeDataSource(
        const [],
        error: const ApiException(status: 500, title: 'x'),
      ),
      initialSku: 'COL-QUEEN',
    );

    expect(find.text('No se pudo cargar'), findsOneWidget);
  });

  testWidgets('escanear un SKU lo busca', (tester) async {
    final fake = _FakeDataSource([_location(sku: 'TV-55')]);
    await _pump(tester, fake, scanner: FakeCodeScanner(['TV-55']));

    await tester.tap(find.byTooltip('Escanear SKU'));
    await tester.pumpAndSettle();

    expect(fake.queries.single.sku, 'TV-55');
  });

  testOnScreens('no se desborda en ningún tamaño', (tester, screen) async {
    await _pump(
      tester,
      _FakeDataSource([_location()]),
      initialSku: 'COL-QUEEN',
    );

    expect(tester.takeException(), isNull);
  });
}
