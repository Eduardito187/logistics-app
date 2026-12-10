import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/models/reschedule_shipments_request.dart';
import '../../../../core/api/models/reschedule_shipments_result.dart';
import '../../data/repositories/shipment_actions_repository_impl.dart';
import '../repositories/shipment_actions_repository.dart';

/// Query: vista previa de una reprogramación (no cambia nada).
class PreviewReschedule {
  const PreviewReschedule(this._repo);

  final ShipmentActionsRepository _repo;

  Future<RescheduleShipmentsResult> call(RescheduleShipmentsRequest request) =>
      _repo.previewReschedule(request);
}

final previewRescheduleProvider = Provider<PreviewReschedule>(
  (ref) => PreviewReschedule(ref.watch(shipmentActionsRepositoryProvider)),
);
