import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/api/export.dart';
import '../../../../../core/icons/icons.dart';
import '../../../../../core/offline/submit_feedback.dart';
import '../../../../../core/text/order_reference.dart';
import '../../../../../core/layout/breakpoints.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../domain/store_stop.dart';
import '../../controllers/arrival_reporter.dart';
import '../../controllers/driver_controllers.dart';
import '../../controllers/inspection_history_controller.dart';
import '../../controllers/locally_settled_stops.dart';
import '../../driver_common.dart';
import '../../failed_delivery_screen.dart';
import '../../pod_screen.dart';
import '../../scan_mode.dart';
import '../../scan_units_screen.dart';
import '../../store_drop_screen.dart';
import 'delivery_sheet.dart';

/// Abre un paso de la entrega y, al volver, refresca la ruta y el estado de la
/// entrega (la parada pudo cerrarse y la siguiente pasa a ser la actual).
Future<void> openDeliveryStep(
  BuildContext context,
  WidgetRef ref,
  DriverRouteStop stop,
  Widget screen,
) async {
  await Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => screen));
  if (!context.mounted) return;
  ref
    ..invalidate(driverRouteProvider)
    ..invalidate(deliveryStateProvider(stop.shipmentId));
}

Widget unloadScreenFor(DriverRouteStop stop) => ScanUnitsScreen(
  mode: ScanMode.unload,
  shipmentId: stop.shipmentId,
  nodeId: stop.id,
  title: 'Escanear productos · parada ${stop.sequence}',
);

/// Botones del pie según el paso de la entrega:
/// - en curso: "Entregar pedido" (con foto obligatoria), "Escanear productos"
///   (QR o código de barras de las etiquetas) y "No se pudo entregar";
/// - ya cerrada (entregada o fallida): "Siguiente entrega".
class DeliveryActionsBar extends ConsumerWidget {
  const DeliveryActionsBar({super.key, required this.stop});

  final DriverRouteStop stop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // BLOQUEO PRE-SALIDA: si la inspección (checklist) del camión de esta salida
    // está pendiente, el chofer NO puede empezar a entregar. Se reemplazan las
    // acciones por un llamado a hacer la inspección. Es fail-open: solo bloquea
    // cuando SE SABE que falta (ver `preTripChecklistPendingProvider`).
    if (ref.watch(preTripChecklistPendingProvider)) {
      return const _ChecklistRequiredBar();
    }
    // "Cerrada" se decide por el estado EFECTIVO de ESTA parada: lo que el
    // chofer resolvió en este teléfono (POD/fallida ya hacen `settle`) o el
    // estado de la parada del backend. NUNCA por `deliveryStateProvider` (el
    // estado de la ENTREGA del envío): si el backend devolvía el envío como
    // "delivered" por su cuenta, aparecía "Siguiente entrega" para una parada
    // que el chofer NO había entregado y, al tocarla, la marcaba entregada.
    final settled = ref.watch(locallySettledStopsProvider);
    final closed =
        effectiveStopStatus(stop, settled) != DriverRouteStopStatus.pending;

    return Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: 12,
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: closed
                  ? FilledButton.icon(
                      // La parada YA está resuelta (el POD/fallida hicieron
                      // `settle`): este botón solo refresca la ruta para pasar a
                      // la siguiente. NUNCA marca la parada por su cuenta (eso
                      // entregaba paradas que el chofer no había entregado).
                      onPressed: () => ref.invalidate(driverRouteProvider),
                      icon: const AnimatedAppIcon(AppIcon.arrowForward),
                      label: const Text('Siguiente entrega'),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Resumen compacto del cliente + acceso a los DATOS del
                        // pedido (modal bajo demanda).
                        _DeliverySummary(stop: stop),
                        const SizedBox(height: 10),
                        // "Llegué": reporte manual de llegada (por si el GPS no
                        // disparó la geocerca). Al reportarse (manual o auto),
                        // muestra "Llegada registrada".
                        _ArrivalButton(stop: stop),
                        const SizedBox(height: 10),
                        // Las 3 acciones en UN grupo de botones en una sola fila
                        // (antes ocupaban 2 filas): "Entregar" destacado y las
                        // otras dos al lado. Ocupa menos alto → más mapa visible.
                        _ActionGroup(
                          // Parada de TIENDA: el camión deja el pedido (escaneo
                          // + foto), no es una entrega al cliente con firma.
                          deliverLabel: isStoreStop(stop)
                              ? 'Entregar en tienda'
                              : 'Entregar',
                          onDeliver: () => openDeliveryStep(
                            context,
                            ref,
                            stop,
                            isStoreStop(stop)
                                ? StoreDropScreen(stop: stop)
                                : PodScreen(stop: stop),
                          ),
                          onFailed: () => openDeliveryStep(
                            context,
                            ref,
                            stop,
                            FailedDeliveryScreen(stop: stop),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Las dos acciones del paso en UN grupo compacto de una sola fila:
/// "Entregar" (acción principal, relleno de marca; el POD YA escanea el
/// producto, toma la foto y la firma) y "No se pudo" (en rojo). Antes había un
/// tercer botón "Escanear" suelto: era redundante (la entrega ya escanea) y
/// confundía, así que se quitó.
class _ActionGroup extends StatelessWidget {
  const _ActionGroup({
    required this.onDeliver,
    required this.onFailed,
    this.deliverLabel = 'Entregar',
  });

  final String deliverLabel;
  final VoidCallback onDeliver;
  final VoidCallback onFailed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      // IntrinsicHeight: los segmentos miden su contenido (ícono + etiqueta) y
      // el divisor iguala al más alto. Así crece con "letra grande" sin
      // desbordar (antes un alto fijo cortaba 2px).
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _Segment(
                icon: AppIcon.capture,
                label: deliverLabel,
                onTap: onDeliver,
                background: AppColors.brand,
                foreground: Colors.white,
              ),
            ),
            const _GroupDivider(),
            Expanded(
              child: _Segment(
                icon: AppIcon.cancel,
                label: 'No se pudo',
                onTap: onFailed,
                foreground: AppColors.danger,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Un segmento del grupo: ícono arriba + etiqueta abajo, todo tocable.
class _Segment extends StatelessWidget {
  const _Segment({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.foreground,
    this.background,
  });

  final AppIcon icon;
  final String label;
  final VoidCallback onTap;
  final Color foreground;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background ?? Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedAppIcon(icon, size: 22, color: foreground),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    color: foreground,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Divisor fino entre segmentos del grupo.
class _GroupDivider extends StatelessWidget {
  const _GroupDivider();

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      width: 1,
      thickness: 1,
      color: Theme.of(context).colorScheme.outlineVariant,
    );
  }
}

/// Fila compacta (siempre visible en la barra) con el cliente de la parada y un
/// botón "Ver pedido" que abre los DATOS completos (teléfono, dirección,
/// productos) en un modal. Reemplaza a la hoja que antes tapaba medio mapa.
class _DeliverySummary extends StatelessWidget {
  const _DeliverySummary({required this.stop});

  final DriverRouteStop stop;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // El chofer SIEMPRE ve un código de pedido para identificarlo (corto si el
    // backend solo mandó el UUID). El nombre cae a "Parada N" (nunca un UUID).
    final code = orderCodeLabel(stop.orderReference);
    final name =
        stop.customerName ??
        readableOrderReference(stop.orderReference) ??
        'Parada ${stop.sequence}';
    return Material(
      key: const Key('delivery-summary'),
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => showDeliveryDetailsSheet(context, stop),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                child: Text(
                  _initials(name),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      code == null ? 'Toca para ver el pedido' : 'Pedido $code',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              // Chevron como afordancia de "abrir" (toda la fila es el botón):
              // evita un botón con texto que, con letra grande, desbordaba.
              const AnimatedAppIcon(
                AppIcon.chevronRight,
                size: 22,
                excludeFromSemantics: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Barra de bloqueo: el chofer debe hacer la inspección pre-salida del camión
/// antes de poder iniciar las entregas de esta salida. Reemplaza las acciones
/// de entrega por un llamado claro a completar el checklist.
class _ChecklistRequiredBar extends StatelessWidget {
  const _ChecklistRequiredBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      elevation: 12,
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const AnimatedAppIcon(
                        AppIcon.checklist,
                        size: 24,
                        color: AppColors.hcWarning,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Primero hacé la inspección del camión. Sin el '
                          'checklist pre-salida no podés empezar a entregar.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: () => context.push('/driver/checklist'),
                    icon: const AnimatedAppIcon(
                      AppIcon.checklist,
                      color: Colors.white,
                    ),
                    label: const Text('Hacer inspección pre-salida'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Botón "Llegué" (reporte MANUAL de llegada, `source: manual`), por si el GPS
/// no disparó la geocerca. Una vez reportada la llegada (manual o automática, o
/// ya confirmada por el backend) muestra "Llegada registrada" en vez del botón.
class _ArrivalButton extends ConsumerStatefulWidget {
  const _ArrivalButton({required this.stop});

  final DriverRouteStop stop;

  @override
  ConsumerState<_ArrivalButton> createState() => _ArrivalButtonState();
}

class _ArrivalButtonState extends ConsumerState<_ArrivalButton> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final stop = widget.stop;
    final reported =
        ref.watch(reportedArrivalsProvider).contains(stop.id) ||
        stop.arrivedAt != null;
    if (reported) {
      final theme = Theme.of(context);
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AnimatedAppIcon(
            AppIcon.success,
            size: 20,
            color: AppColors.success,
          ),
          const SizedBox(width: 8),
          Text(
            'Llegada registrada',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.success,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );
    }
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: _busy ? null : _report,
          icon: AnimatedAppIcon(
            AppIcon.place,
            state: _busy ? AppIconState.loading : AppIconState.idle,
          ),
          label: const Text('Llegué'),
        ),
        const SizedBox(height: 4),
        // El mapa ya marca la llegada solo (geocerca); este botón es el respaldo
        // manual. El subtítulo evita la duda de "¿tengo que tocarlo siempre?".
        Text(
          'Solo si el mapa no detectó tu llegada.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  Future<void> _report() async {
    setState(() => _busy = true);
    try {
      // El GPS acompaña el reporte si hay señal; nunca traba el tap.
      final fix = await currentFix(ref);
      if (!mounted) return;
      final outcome = await submitArrival(
        ref,
        stop: widget.stop,
        source: StopArrivedRequestSource.manual,
        fix: fix,
      );
      if (!mounted) return;
      showSubmitOutcome(context, outcome);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

/// Iniciales (1-2) del nombre para el avatar del resumen.
String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  if (parts.isEmpty) return '?';
  final letters = parts.take(2).map((p) => p[0].toUpperCase()).join();
  return letters.isEmpty ? '?' : letters;
}
