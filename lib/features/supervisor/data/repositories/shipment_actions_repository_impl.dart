import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/models/daily_kpis.dart';
import '../../../../core/api/models/reschedule_shipments_request.dart';
import '../../../../core/api/models/reschedule_shipments_result.dart';
import '../../../../core/api/models/shipment_summary.dart';
import '../../domain/cod_result.dart';
import '../../domain/repositories/shipment_actions_repository.dart';
import '../../domain/service_level.dart';
import '../../domain/service_level_result.dart';
import '../datasources/shipment_actions_remote_data_source.dart';

/// Implementación del contrato de acciones de oficina: delega en el data source
/// remoto, que es quien habla con el cliente API.
class ShipmentActionsRepositoryImpl implements ShipmentActionsRepository {
  ShipmentActionsRepositoryImpl(this._remote);

  final ShipmentActionsRemoteDataSource _remote;

  @override
  Future<ServiceLevelResult> setServiceLevel({
    required String shipmentId,
    required ServiceLevel serviceLevel,
    int? slaMinutes,
  }) => _remote.setServiceLevel(
    shipmentId: shipmentId,
    serviceLevel: serviceLevel,
    slaMinutes: slaMinutes,
  );

  @override
  Future<CodResult> setCod({
    required String shipmentId,
    int? codAmountCents,
    String? codCurrency,
  }) => _remote.setCod(
    shipmentId: shipmentId,
    codAmountCents: codAmountCents,
    codCurrency: codCurrency,
  );

  @override
  Future<RescheduleShipmentsResult> previewReschedule(
    RescheduleShipmentsRequest request,
  ) => _remote.previewReschedule(request);

  @override
  Future<RescheduleShipmentsResult> applyReschedule(
    RescheduleShipmentsRequest request,
  ) => _remote.applyReschedule(request);

  @override
  Future<DailyKpis> getDailyKpis({
    DateTime? date,
    String? nodeId,
    String? vehicleId,
    String? driverId,
  }) => _remote.getDailyKpis(
    date: date,
    nodeId: nodeId,
    vehicleId: vehicleId,
    driverId: driverId,
  );

  @override
  Future<ShipmentSummary> getShipmentSummary({DateTime? date}) =>
      _remote.getShipmentSummary(date: date);
}

/// Provider del repositorio expuesto con el **tipo interfaz**.
final shipmentActionsRepositoryProvider = Provider<ShipmentActionsRepository>(
  (ref) => ShipmentActionsRepositoryImpl(
    ref.watch(shipmentActionsRemoteDataSourceProvider),
  ),
);
