import '../../../../core/api/models/daily_kpis.dart';
import '../../../../core/api/models/reschedule_shipments_request.dart';
import '../../../../core/api/models/reschedule_shipments_result.dart';
import '../../../../core/api/models/shipment_summary.dart';
import '../cod_result.dart';
import '../service_level.dart';
import '../service_level_result.dart';

/// Contrato de las acciones de OFICINA del supervisor/planificador/admin sobre
/// envíos: nivel de servicio, cobro contra entrega, reprogramación y los KPIs
/// del día. Son acciones en línea (no pasan por la cola offline). La capa de
/// `data` lo implementa; los casos de uso dependen de esta interfaz.
abstract interface class ShipmentActionsRepository {
  /// Fija el nivel de servicio de un envío.
  Future<ServiceLevelResult> setServiceLevel({
    required String shipmentId,
    required ServiceLevel serviceLevel,
    int? slaMinutes,
  });

  /// Fija (o limpia) el monto de cobro contra entrega de un envío.
  /// `codAmountCents` nulo o 0 limpia el cobro.
  Future<CodResult> setCod({
    required String shipmentId,
    int? codAmountCents,
    String? codCurrency,
  });

  /// Vista previa de una reprogramación: no cambia nada, informa a qué envíos
  /// alcanza y cuáles se omiten.
  Future<RescheduleShipmentsResult> previewReschedule(
    RescheduleShipmentsRequest request,
  );

  /// Aplica la reprogramación (reservada a planificador/admin/chofer según el
  /// alcance).
  Future<RescheduleShipmentsResult> applyReschedule(
    RescheduleShipmentsRequest request,
  );

  /// KPIs operativos del día (acotados por rol en el servidor).
  Future<DailyKpis> getDailyKpis({
    DateTime? date,
    String? nodeId,
    String? vehicleId,
    String? driverId,
  });

  /// Resumen agregado de envíos del día (totales por estado, planes, alertas).
  Future<ShipmentSummary> getShipmentSummary({DateTime? date});
}
