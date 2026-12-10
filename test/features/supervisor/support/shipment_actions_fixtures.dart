import 'package:logistics_app/core/api/models/daily_kpis.dart';
import 'package:logistics_app/core/api/models/daily_kpis_scope.dart';
import 'package:logistics_app/core/api/models/failed_by_reason.dart';
import 'package:logistics_app/core/api/models/shipment_summary.dart';

// Datos de ejemplo para los tests del tablero de KPIs.

DailyKpis dailyKpis({
  DateTime? date,
  int deliveriesTotal = 20,
  int delivered = 14,
  int failed = 3,
  int rescheduled = 1,
  int pending = 2,
  num? onTimeRate = 0.85,
  num? firstAttemptSuccessRate = 0.9,
  num? avgStopMinutes = 12,
  int? km = 240,
  List<FailedByReason> failedByReason = const [
    FailedByReason(reason: 'cliente_ausente', count: 2),
    FailedByReason(reason: 'direccion_incorrecta', count: 1),
  ],
}) => DailyKpis(
  date: date ?? DateTime(2026, 12, 9),
  scope: DailyKpisScope.fleet,
  deliveriesTotal: deliveriesTotal,
  delivered: delivered,
  failed: failed,
  rescheduled: rescheduled,
  pending: pending,
  onTimeRate: onTimeRate,
  firstAttemptSuccessRate: firstAttemptSuccessRate,
  avgStopMinutes: avgStopMinutes,
  km: km,
  failedByReason: failedByReason,
  generatedAt: date ?? DateTime(2026, 12, 9, 18),
);

ShipmentSummary shipmentSummary({
  int total = 25,
  Map<String, int> byStatus = const {
    'DELIVERED': 14,
    'PLANNED': 8,
    'FAILED': 3,
  },
  Map<String, int> byExecutionStatus = const {'IN_PROGRESS': 2},
  int activePlans = 4,
  int openAlerts = 1,
  int unitsTotal = 60,
}) => ShipmentSummary(
  dateFrom: DateTime(2026, 12, 9),
  dateTo: DateTime(2026, 12, 9),
  total: total,
  byStatus: byStatus,
  byExecutionStatus: byExecutionStatus,
  activePlans: activePlans,
  openAlerts: openAlerts,
  unitsTotal: unitsTotal,
  generatedAt: DateTime(2026, 12, 9, 18),
);
