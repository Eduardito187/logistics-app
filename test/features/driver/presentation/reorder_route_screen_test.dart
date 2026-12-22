import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/export.dart';
import 'package:logistics_app/features/driver/domain/repositories/driver_route_repository.dart';
import 'package:logistics_app/features/driver/domain/usecases/reorder_route_stops.dart';
import 'package:logistics_app/features/driver/presentation/controllers/driver_controllers.dart';
import 'package:logistics_app/features/driver/presentation/reorder_route_screen.dart';

import '../../../support/button_finders.dart';
import '../support/driver_test_support.dart';

class _FakeRepo implements DriverRouteRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Caso de uso de reordenamiento falso: registra los ids recibidos y devuelve
/// la ruta dada, sin tocar la red.
class _RecordingReorder extends ReorderRouteStops {
  _RecordingReorder(this.route) : super(_FakeRepo());

  final DriverRoute route;
  List<String>? capturedIds;
  String? capturedVehicle;
  int calls = 0;

  @override
  Future<DriverRoute> call({
    required String vehicleId,
    required List<String> shipmentIds,
    DateTime? occurredAt,
  }) async {
    calls++;
    capturedVehicle = vehicleId;
    capturedIds = shipmentIds;
    return route;
  }
}

void main() {
  DriverRoute routeWith(List<DriverRouteStop> stops) =>
      buildRoute(stops: stops, totalStops: stops.length);

  testWidgets('solo lista las paradas pendientes y guarda el orden actual', (
    tester,
  ) async {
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
        status: DriverRouteStopStatus.completed,
      ),
      buildStop(
        id: 's3',
        shipmentId: 'ship-3',
        sequence: 3,
        customerName: 'Carla',
      ),
    ];
    final route = routeWith(stops);
    final reorder = _RecordingReorder(route);

    await pumpScoped(
      tester,
      tall: true,
      overrides: [
        assignedVehicleIdProvider.overrideWithValue('v1'),
        driverRouteProvider.overrideWith((ref) async => route),
        reorderRouteStopsProvider.overrideWithValue(reorder),
      ],
      child: ReorderRouteScreen(route: route),
    );

    // La parada completada (Beto) no se ofrece para reordenar.
    expect(find.text('Ana'), findsOneWidget);
    expect(find.text('Carla'), findsOneWidget);
    expect(find.text('Beto'), findsNothing);

    await tester.tap(find.text('Guardar nuevo orden'));
    await tester.pumpAndSettle();

    // Se mandó al backend el nuevo orden (las dos pendientes, en orden actual).
    expect(reorder.calls, 1);
    expect(reorder.capturedVehicle, 'v1');
    expect(reorder.capturedIds, ['ship-1', 'ship-3']);
  });

  testWidgets('con una sola parada pendiente no se puede reordenar', (
    tester,
  ) async {
    final stops = [
      buildStop(id: 's1', shipmentId: 'ship-1', sequence: 1),
      buildStop(
        id: 's2',
        shipmentId: 'ship-2',
        sequence: 2,
        status: DriverRouteStopStatus.failed,
      ),
    ];
    final route = routeWith(stops);
    final reorder = _RecordingReorder(route);

    await pumpScoped(
      tester,
      tall: true,
      overrides: [
        assignedVehicleIdProvider.overrideWithValue('v1'),
        driverRouteProvider.overrideWith((ref) async => route),
        reorderRouteStopsProvider.overrideWithValue(reorder),
      ],
      child: ReorderRouteScreen(route: route),
    );

    expect(
      find.text('No hay paradas pendientes para reordenar.'),
      findsWidgets,
    );

    // El botón no queda inerte, pero al tocarlo no manda nada al backend.
    final button = tester.widget<FilledButton>(
      findButtonWithText<FilledButton>('Guardar nuevo orden'),
    );
    expect(button.onPressed, isNotNull);
    await tester.tap(find.text('Guardar nuevo orden'));
    await tester.pumpAndSettle();
    expect(reorder.calls, 0);
  });
}
