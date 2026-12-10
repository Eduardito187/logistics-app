import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/shipment_actions_repository_impl.dart';
import '../repositories/shipment_actions_repository.dart';
import '../service_level.dart';
import '../service_level_result.dart';

/// Command: fija el nivel de servicio de un envío.
class SetServiceLevel {
  const SetServiceLevel(this._repo);

  final ShipmentActionsRepository _repo;

  Future<ServiceLevelResult> call({
    required String shipmentId,
    required ServiceLevel serviceLevel,
    int? slaMinutes,
  }) => _repo.setServiceLevel(
    shipmentId: shipmentId,
    serviceLevel: serviceLevel,
    slaMinutes: slaMinutes,
  );
}

final setServiceLevelProvider = Provider<SetServiceLevel>(
  (ref) => SetServiceLevel(ref.watch(shipmentActionsRepositoryProvider)),
);
