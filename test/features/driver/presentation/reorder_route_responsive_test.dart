import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/export.dart';
import 'package:logistics_app/features/driver/domain/repositories/driver_route_repository.dart';
import 'package:logistics_app/features/driver/domain/usecases/reorder_route_stops.dart';
import 'package:logistics_app/features/driver/presentation/controllers/driver_controllers.dart';
import 'package:logistics_app/features/driver/presentation/reorder_route_screen.dart';

import '../../../support/screen_sizes.dart';
import '../support/driver_test_support.dart';

class _FakeRepo implements DriverRouteRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeReorder extends ReorderRouteStops {
  _FakeReorder(this.route) : super(_FakeRepo());

  final DriverRoute route;

  @override
  Future<DriverRoute> call({
    required String vehicleId,
    required List<String> shipmentIds,
    DateTime? occurredAt,
  }) async => route;
}

void main() {
  testOnScreens('reordenar ruta no se desborda', (tester, screen) async {
    final stops = [
      buildStop(
        id: 's1',
        shipmentId: 'ship-1',
        sequence: 1,
        customerName: 'Ana',
      ),
      buildStop(
        id: 's2',
        shipmentId: 'ship-2',
        sequence: 2,
        customerName: 'Beto',
      ),
      buildStop(
        id: 's3',
        shipmentId: 'ship-3',
        sequence: 3,
        customerName: 'Carla',
      ),
    ];
    final route = buildRoute(stops: stops, totalStops: stops.length);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          assignedVehicleIdProvider.overrideWithValue('v1'),
          driverRouteProvider.overrideWith((ref) async => route),
          reorderRouteStopsProvider.overrideWithValue(_FakeReorder(route)),
        ],
        child: MaterialApp(
          home: withTextScale(ReorderRouteScreen(route: route)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Guardar nuevo orden'), findsOneWidget);
  });
}
