import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/models/reschedule_shipments_request.dart';
import '../../../../core/api/models/reschedule_shipments_result.dart';
import '../../data/repositories/shipment_actions_repository_impl.dart';
import '../repositories/shipment_actions_repository.dart';

/// Command: aplica una reprogramación de envíos.
class ApplyReschedule {
  const ApplyReschedule(this._repo);

  final ShipmentActionsRepository _repo;

  Future<RescheduleShipmentsResult> call(RescheduleShipmentsRequest request) =>
      _repo.applyReschedule(request);
}

final applyRescheduleProvider = Provider<ApplyReschedule>(
  (ref) => ApplyReschedule(ref.watch(shipmentActionsRepositoryProvider)),
);
