import '../../../core/api/models/daily_kpis.dart';
import '../../../core/api/models/shipment_summary.dart';

/// Datos del tablero de KPIs del día: los KPIs operativos (`kpis/daily`) y el
/// resumen agregado de envíos (`shipments/summary`), leídos en paralelo.
class DailyBoard {
  const DailyBoard({required this.kpis, required this.summary});

  final DailyKpis kpis;
  final ShipmentSummary summary;
}
