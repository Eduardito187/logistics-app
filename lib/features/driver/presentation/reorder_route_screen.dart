import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/export.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/primary_action_footer.dart';
import '../domain/usecases/reorder_route_stops.dart';
import 'controllers/driver_controllers.dart';
import 'controllers/locally_settled_stops.dart';
import 'widgets/route_points.dart';

/// Reordena las paradas que todavía faltan de la ruta del camión. El chofer
/// arrastra para elegir el orden en que las va a visitar; al guardar se manda al
/// backend (fuente de verdad) y se refresca la hoja de ruta. Las paradas ya
/// atendidas (entregadas, fallidas, reprogramadas) NO se tocan: solo se
/// reordenan las pendientes.
class ReorderRouteScreen extends ConsumerStatefulWidget {
  const ReorderRouteScreen({super.key, required this.route});

  final DriverRoute route;

  @override
  ConsumerState<ReorderRouteScreen> createState() => _ReorderRouteScreenState();
}

class _ReorderRouteScreenState extends ConsumerState<ReorderRouteScreen> {
  late List<DriverRouteStop> _ordered;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // Solo las paradas que siguen pendientes (según el estado efectivo, que
    // incluye lo resuelto en este teléfono) entran al reordenamiento.
    final settled = ref.read(locallySettledStopsProvider);
    _ordered = [
      for (final stop in sortedStops(widget.route))
        if (effectiveStopStatus(stop, settled) == DriverRouteStopStatus.pending)
          stop,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reordenar paradas')),
      bottomNavigationBar: PrimaryActionFooter(
        label: 'Guardar nuevo orden',
        icon: AppIcon.save,
        busy: _busy,
        missingText: _ordered.length < 2
            ? 'No hay paradas pendientes para reordenar.'
            : null,
        onPressed: _save,
      ),
      body: ResponsiveBody(
        maxWidth: AppBreakpoints.maxFormWidth,
        child: _ordered.length < 2
            ? const _NothingToReorder()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'Arrastrá las paradas para elegir el orden en que las vas '
                      'a visitar.',
                    ),
                  ),
                  Expanded(
                    child: ReorderableListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: _ordered.length,
                      onReorder: _busy ? (_, _) {} : _onReorder,
                      itemBuilder: (context, i) {
                        final stop = _ordered[i];
                        return _StopHandleTile(
                          key: ValueKey(stop.id),
                          index: i,
                          stop: stop,
                          enabled: !_busy,
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      // ReorderableListView entrega el índice destino contando ANTES de sacar
      // el elemento: al bajar hay que descontar uno.
      if (newIndex > oldIndex) newIndex -= 1;
      final moved = _ordered.removeAt(oldIndex);
      _ordered.insert(newIndex, moved);
    });
  }

  Future<void> _save() async {
    if (_ordered.length < 2) {
      showInfoSnack(
        context,
        'No hay paradas pendientes para reordenar.',
        bottomClearance: kBottomActionClearance,
      );
      return;
    }
    final vehicleId = ref.read(assignedVehicleIdProvider);
    if (vehicleId == null) {
      showInfoSnack(
        context,
        'Sin vehículo asignado.',
        bottomClearance: kBottomActionClearance,
      );
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(reorderRouteStopsProvider)
          .call(
            vehicleId: vehicleId,
            shipmentIds: [for (final stop in _ordered) stop.shipmentId],
          );
      if (!mounted) return;
      // El backend persistió el nuevo orden: se refresca la hoja de ruta por la
      // vía normal (reconciliación con lo resuelto localmente).
      ref.invalidate(driverRouteProvider);
      showSuccessSnack(
        context,
        'Orden de paradas actualizado.',
        bottomClearance: kBottomActionClearance,
      );
      Navigator.of(context).pop();
    } on ApiException catch (e) {
      if (mounted) {
        showErrorSnack(context, e, bottomClearance: kBottomActionClearance);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

/// Fila de una parada en el reordenamiento: número de orden, cliente y
/// dirección, con el asa para arrastrar al costado.
class _StopHandleTile extends StatelessWidget {
  const _StopHandleTile({
    super.key,
    required this.index,
    required this.stop,
    required this.enabled,
  });

  final int index;
  final DriverRouteStop stop;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          child: Text(
            '${index + 1}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        title: Text(
          stop.customerName?.trim().isNotEmpty == true
              ? stop.customerName!.trim()
              : 'Parada ${index + 1}',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: stop.address?.trim().isNotEmpty == true
            ? Text(stop.address!.trim())
            : null,
        trailing: ReorderableDragStartListener(
          index: index,
          enabled: enabled,
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: AnimatedAppIcon(AppIcon.swap),
          ),
        ),
      ),
    );
  }
}

/// Cuando no hay al menos dos paradas pendientes, no hay nada que reordenar.
class _NothingToReorder extends StatelessWidget {
  const _NothingToReorder();

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Text(
        'No hay paradas pendientes para reordenar.',
        textAlign: TextAlign.center,
      ),
    ),
  );
}
