import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/icons/icons.dart';
import '../../../../core/layout/responsive_body.dart';
import '../../../../core/offline/submit_outcome.dart';
import '../../../../core/widgets/empty_state.dart';
import 'carrier_scan_record.dart';
import 'scan_outcome_pill.dart';

/// Formato de hora de las filas: se crea una sola vez (no en cada build).
final DateFormat _timeFormat = DateFormat.Hm();

/// Cuerpo común de las pantallas de escaneo del transportista (recoger y
/// entregar): lista perezosa de los productos de la sesión y el botón grande de
/// escanear fijo al pie. En tablets el contenido se centra con ancho máximo.
class CarrierScanSessionView extends StatelessWidget {
  const CarrierScanSessionView({
    super.key,
    required this.records,
    required this.emptyIcon,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.rowIcon,
    required this.actionLabel,
    required this.busy,
    required this.onAction,
    this.actionStyle,
  });

  final List<CarrierScanRecord> records;
  final AppIcon emptyIcon;
  final String emptyTitle;
  final String emptyMessage;
  final AppIcon rowIcon;
  final String actionLabel;
  final bool busy;
  final VoidCallback onAction;
  final ButtonStyle? actionStyle;

  @override
  Widget build(BuildContext context) {
    return ResponsiveBody(
      child: Column(
        children: [
          Expanded(
            child: records.isEmpty
                // Scrollable para que con letra grande en teléfonos chicos el
                // estado vacío no se desborde.
                ? SingleChildScrollView(
                    child: EmptyState(
                      icon: emptyIcon,
                      title: emptyTitle,
                      message: emptyMessage,
                    ),
                  )
                // ListView.builder: solo construye las filas visibles (una
                // sesión puede tener cientos de productos en un teléfono de
                // 1 GB).
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    itemCount: records.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: CarrierScanTile(
                        record: records[index],
                        icon: rowIcon,
                      ),
                    ),
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: busy ? null : onAction,
                  style: actionStyle,
                  // En acción: el láser barre mientras se escanea/registra.
                  icon: AnimatedAppIcon(
                    AppIcon.scan,
                    state: busy ? AppIconState.loading : AppIconState.idle,
                  ),
                  label: Text(actionLabel),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fila de un producto escaneado en la sesión: producto, código corto de la
/// etiqueta, hora y la pastilla del resultado del envío (lo encolado se ve como
/// "Enviado").
///
/// La pastilla va DEBAJO del texto (no a la derecha como en un ListTile): en un
/// teléfono de 320 dp con letra 1.3x la pastilla a la derecha dejaba ~100 dp
/// para el texto, que se partía en muchas líneas.
class CarrierScanTile extends StatelessWidget {
  const CarrierScanTile({super.key, required this.record, required this.icon});

  final CarrierScanRecord record;
  final AppIcon icon;

  /// Código corto y legible de la etiqueta (últimos 6): el id interno completo
  /// (un ULID de 26 caracteres) es ruido para el transportista.
  static String _shortLabel(String unitId) =>
      unitId.length <= 8 ? unitId : '…${unitId.substring(unitId.length - 6)}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              // Resultado de la lectura: éxito (enviado/encolado) o error. La
              // key hace que cada registro nuevo remonte y anime su resultado.
              child: AnimatedAppIcon(
                record.outcome == SubmitOutcome.failed ? AppIcon.error : icon,
                key: ValueKey(
                  '${record.unitId}@${record.at.microsecondsSinceEpoch}',
                ),
                state: record.outcome == SubmitOutcome.failed
                    ? AppIconState.error
                    : AppIconState.success,
                excludeFromSemantics: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Etiqueta ${_shortLabel(record.unitId)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ScanOutcomePill(record.outcome),
                      Text(
                        _timeFormat.format(record.at),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
