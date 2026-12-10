import 'package:flutter/material.dart';

import '../../../../core/api/models/daily_kpis.dart';
import '../../../../core/api/models/failed_by_reason.dart';
import '../../../../core/api/models/shipment_summary.dart';
import '../../../../core/icons/icons.dart';
import '../../../../core/layout/breakpoints.dart';
import '../../../../core/layout/nav_clearance.dart';
import '../../../../core/layout/responsive_body.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/stat_tile.dart';
import '../../domain/daily_board.dart';
import '../supervisor_labels.dart';

/// Cuerpo del tablero de KPIs: mosaicos de indicadores operativos y de resumen
/// de envíos, más los desgloses (fallidas por motivo y envíos por estado).
class KpisBody extends StatelessWidget {
  const KpisBody({super.key, required this.board, required this.date});

  final DailyBoard board;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final DailyKpis kpis = board.kpis;
    final ShipmentSummary summary = board.summary;

    final operational = <Widget>[
      StatTile(
        value: '${kpis.deliveriesTotal}',
        label: 'Entregas del día',
        icon: AppIcon.deliver,
      ),
      StatTile(
        value: '${kpis.delivered}',
        label: 'Entregadas',
        icon: AppIcon.success,
        color: AppColors.success,
      ),
      StatTile(
        value: '${kpis.failed}',
        label: 'Fallidas',
        icon: AppIcon.cancel,
        color: AppColors.danger,
      ),
      StatTile(
        value: '${kpis.rescheduled}',
        label: 'Reprogramadas',
        icon: AppIcon.myDay,
        color: AppColors.warning,
      ),
      StatTile(
        value: '${kpis.pending}',
        label: 'Pendientes',
        icon: AppIcon.pending,
        color: AppColors.info,
      ),
      StatTile(
        value: _percent(kpis.onTimeRate),
        label: 'A tiempo',
        icon: AppIcon.verified,
      ),
      StatTile(
        value: _percent(kpis.firstAttemptSuccessRate),
        label: 'Primer intento',
        icon: AppIcon.check,
      ),
      StatTile(
        value: _minutes(kpis.avgStopMinutes),
        label: 'Promedio por parada',
        icon: AppIcon.pending,
      ),
      StatTile(
        value: kpis.km == null ? '—' : '${kpis.km} km',
        label: 'Kilómetros',
        icon: AppIcon.route,
      ),
    ];

    final summaryTiles = <Widget>[
      StatTile(
        value: '${summary.total}',
        label: 'Envíos',
        icon: AppIcon.orders,
      ),
      StatTile(
        value: '${summary.unitsTotal}',
        label: 'Productos',
        icon: AppIcon.receive,
      ),
      StatTile(
        value: '${summary.activePlans}',
        label: 'Rutas en curso',
        icon: AppIcon.plans,
        color: AppColors.info,
      ),
      StatTile(
        value: '${summary.openAlerts}',
        label: 'Alertas abiertas',
        icon: summary.openAlerts > 0 ? AppIcon.roleAlerts : AppIcon.alerts,
        color: summary.openAlerts > 0 ? AppColors.warning : AppColors.success,
      ),
    ];

    final byStatus = _nonZero(summary.byStatus);

    return ResponsiveBody(
      maxWidth: _maxWidth,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          navScrollBottomPadding(context),
        ),
        children: [
          SectionCard(
            title: 'Operación de ${formatDay(date)}',
            child: _TileGrid(tiles: operational),
          ),
          const SizedBox(height: 16),
          SectionCard(
            title: 'Resumen de envíos',
            child: _TileGrid(tiles: summaryTiles),
          ),
          if (kpis.failedByReason.isNotEmpty) ...[
            const SizedBox(height: 16),
            SectionCard(
              title: 'Fallidas por motivo',
              child: _Breakdown(
                rows: [
                  for (final FailedByReason r in kpis.failedByReason)
                    (label: _reasonLabel(r.reason), count: r.count),
                ],
              ),
            ),
          ],
          if (byStatus.isNotEmpty) ...[
            const SizedBox(height: 16),
            SectionCard(
              title: 'Envíos por estado',
              child: _Breakdown(
                rows: [
                  for (final entry in byStatus)
                    (label: _statusLabel(entry.key), count: entry.value),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static const double _maxWidth = 1040;

  /// Porcentaje (0..1) como "87 %", o "—" si no hay dato.
  static String _percent(num? rate) =>
      rate == null ? '—' : '${(rate * 100).round()} %';

  /// Minutos promedio como "12 min", o "—".
  static String _minutes(num? value) =>
      value == null ? '—' : '${value.round()} min';

  /// Entradas con conteo mayor a cero, de mayor a menor.
  static List<MapEntry<String, int>> _nonZero(Map<String, int> counts) {
    final entries = [
      for (final entry in counts.entries)
        if (entry.value > 0) entry,
    ]..sort((a, b) => b.value.compareTo(a.value));
    return entries;
  }

  /// Motivo de no-entrega: el catálogo es configurable (slug), así que se
  /// muestra legible (sin guiones bajos, primera en mayúscula).
  static String _reasonLabel(String reason) {
    final clean = reason.replaceAll('_', ' ').trim();
    if (clean.isEmpty) return 'Sin motivo';
    return clean[0].toUpperCase() + clean.substring(1);
  }

  /// Estado del envío legible. Los estados llegan en MAYÚSCULAS estilo enum
  /// (`DELIVERED`, `IN_PROGRESS`): se pasan a minúsculas antes de capitalizar
  /// para no mostrarlos gritando ("Delivered", "In progress", no "DELIVERED").
  static String _statusLabel(String status) =>
      _reasonLabel(status.toLowerCase());
}

typedef _BreakdownRow = ({String label, int count});

/// Lista simple etiqueta → conteo para un desglose.
class _Breakdown extends StatelessWidget {
  const _Breakdown({required this.rows});

  final List<_BreakdownRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) const Divider(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(rows[i].label, style: theme.textTheme.bodyLarge),
              ),
              const SizedBox(width: 12),
              Text(
                '${rows[i].count}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Grilla de mosaicos de alto parejo: 2 por fila en teléfono, 3 en tablet.
/// Mismo criterio que el tablero del día para no desbordar con letra grande.
class _TileGrid extends StatelessWidget {
  const _TileGrid({required this.tiles});

  final List<Widget> tiles;

  static const double _gap = 12;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = AppBreakpoints.columnsFor(constraints.maxWidth) == 1
            ? 2
            : 3;
        final rows = <Widget>[];
        for (var start = 0; start < tiles.length; start += columns) {
          if (start > 0) rows.add(const SizedBox(height: _gap));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < columns; i++) ...[
                    if (i > 0) const SizedBox(width: _gap),
                    Expanded(
                      child: start + i < tiles.length
                          ? tiles[start + i]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
        }
        return Column(children: rows);
      },
    );
  }
}
