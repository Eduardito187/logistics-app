import 'package:logistics_app/core/api/models/daily_kpis.dart';
import 'package:logistics_app/core/api/models/reschedule_shipments_request.dart';
import 'package:logistics_app/core/api/models/reschedule_shipments_result.dart';
import 'package:logistics_app/core/api/models/shipment_summary.dart';
import 'package:logistics_app/features/supervisor/domain/cod_result.dart';
import 'package:logistics_app/features/supervisor/domain/repositories/shipment_actions_repository.dart';
import 'package:logistics_app/features/supervisor/domain/service_level.dart';
import 'package:logistics_app/features/supervisor/domain/service_level_result.dart';

/// Repositorio falso de las acciones de oficina para tests: registra las
/// llamadas con sus argumentos y devuelve valores en memoria (o lanza el
/// `*Error` correspondiente para cubrir el estado de error).
class FakeShipmentActionsRepository implements ShipmentActionsRepository {
  // Nivel de servicio.
  final List<({String shipmentId, ServiceLevel level, int? sla})>
  serviceLevelCalls = [];
  Object? serviceLevelError;
  ServiceLevelResult? serviceLevelResult;

  // Cobro contra entrega.
  final List<({String shipmentId, int? amountCents, String? currency})>
  codCalls = [];
  Object? codError;
  CodResult? codResult;

  // Reprogramación.
  final List<RescheduleShipmentsRequest> previewCalls = [];
  final List<RescheduleShipmentsRequest> applyCalls = [];
  Object? previewError;
  Object? applyError;
  RescheduleShipmentsResult? previewResult;
  RescheduleShipmentsResult? applyResult;

  // KPIs y resumen.
  DailyKpis? kpis;
  ShipmentSummary? summary;
  Object? kpisError;
  Object? summaryError;
  DateTime? lastKpisDate;
  DateTime? lastSummaryDate;
  int kpisCalls = 0;
  int summaryCalls = 0;

  /// Si se setea, las lecturas del tablero esperan a este completer (para probar
  /// que salen en paralelo).
  Future<void>? boardGate;

  @override
  Future<ServiceLevelResult> setServiceLevel({
    required String shipmentId,
    required ServiceLevel serviceLevel,
    int? slaMinutes,
  }) async {
    serviceLevelCalls.add((
      shipmentId: shipmentId,
      level: serviceLevel,
      sla: slaMinutes,
    ));
    if (serviceLevelError != null) throw serviceLevelError!;
    return serviceLevelResult ??
        ServiceLevelResult(
          shipmentId: shipmentId,
          serviceLevel: serviceLevel,
          slaMinutes: slaMinutes,
        );
  }

  @override
  Future<CodResult> setCod({
    required String shipmentId,
    int? codAmountCents,
    String? codCurrency,
  }) async {
    codCalls.add((
      shipmentId: shipmentId,
      amountCents: codAmountCents,
      currency: codCurrency,
    ));
    if (codError != null) throw codError!;
    return codResult ??
        CodResult(
          shipmentId: shipmentId,
          codAmountCents: codAmountCents,
          codCurrency: codCurrency,
        );
  }

  @override
  Future<RescheduleShipmentsResult> previewReschedule(
    RescheduleShipmentsRequest request,
  ) async {
    previewCalls.add(request);
    if (previewError != null) throw previewError!;
    return previewResult ?? const RescheduleShipmentsResult();
  }

  @override
  Future<RescheduleShipmentsResult> applyReschedule(
    RescheduleShipmentsRequest request,
  ) async {
    applyCalls.add(request);
    if (applyError != null) throw applyError!;
    return applyResult ?? const RescheduleShipmentsResult(applied: true);
  }

  @override
  Future<DailyKpis> getDailyKpis({
    DateTime? date,
    String? nodeId,
    String? vehicleId,
    String? driverId,
  }) async {
    kpisCalls++;
    lastKpisDate = date;
    await boardGate;
    if (kpisError != null) throw kpisError!;
    return kpis!;
  }

  @override
  Future<ShipmentSummary> getShipmentSummary({DateTime? date}) async {
    summaryCalls++;
    lastSummaryDate = date;
    await boardGate;
    if (summaryError != null) throw summaryError!;
    return summary!;
  }
}
