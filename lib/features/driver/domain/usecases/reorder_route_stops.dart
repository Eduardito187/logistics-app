import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/export.dart';
import '../../data/repositories/driver_route_repository_impl.dart';
import '../repositories/driver_route_repository.dart';

/// Command (CQRS): reordena las paradas pendientes+saltadas de la ruta abierta
/// del camión. [shipmentIds] son esos envíos en el nuevo orden deseado. El
/// backend valida (deben coincidir con las pendientes+saltadas) y devuelve la
/// ruta ya reordenada, que es la fuente de verdad del nuevo orden.
class ReorderRouteStops {
  const ReorderRouteStops(this._repo);

  final DriverRouteRepository _repo;

  Future<DriverRoute> call({
    required String vehicleId,
    required List<String> shipmentIds,
    DateTime? occurredAt,
  }) => _repo.reorderRouteStops(
    vehicleId: vehicleId,
    shipmentIds: shipmentIds,
    occurredAt: occurredAt ?? DateTime.now(),
  );
}

final reorderRouteStopsProvider = Provider<ReorderRouteStops>(
  (ref) => ReorderRouteStops(ref.watch(driverRouteRepositoryProvider)),
);
