import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/export.dart';
import '../../../core/icons/icons.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/empty_state.dart';
import '../domain/entities/route_navigation.dart';
import '../domain/route_progress.dart';
import 'controllers/driver_controllers.dart';
import 'controllers/locally_settled_stops.dart';
import 'controllers/locally_skipped_stops.dart';
import 'driver_vehicle_gate.dart';
import 'widgets/active_delivery/auto_arrival_reporter.dart';
import 'widgets/active_delivery/delivery_actions_bar.dart';
import 'widgets/active_delivery/delivery_help_sheet.dart';
import 'widgets/active_delivery/delivery_map.dart';
import 'widgets/active_delivery/delivery_status_card.dart';
import 'widgets/active_delivery/map_round_button.dart';

export 'controllers/locally_settled_stops.dart' show currentStopOf;

/// Cierra la entrega: si se abrió EMPUJADA desde otra sección, vuelve atrás; si
/// es la pestaña central del shell (no hay nada que cerrar), va al Inicio. Así
/// la "X" SIEMPRE está y SIEMPRE hace algo (antes a veces quedaba muerta o no
/// aparecía, y confundía).
void _closeOrHome(BuildContext context, WidgetRef ref) {
  final nav = Navigator.of(context);
  if (nav.canPop()) {
    nav.pop();
  } else {
    ref.read(homeTabProvider.notifier).set(0);
  }
}

/// Entrega en curso: el MAPA ocupa casi toda la pantalla. Arriba, la "X" (izq)
/// y "Ayuda" (der) y el estado (parada N de M, hora estimada, progreso). Al
/// pie, una barra compacta con el cliente + "Ver pedido" (abre los datos y el
/// pedido en un modal BAJO DEMANDA, no una hoja siempre abierta que tapaba el
/// mapa) y los botones del paso: entregar con foto, escanear productos, no se
/// pudo.
/// "Ayuda" reúne llamar, navegar y reportar problemas.
class ActiveDeliveryScreen extends ConsumerStatefulWidget {
  const ActiveDeliveryScreen({super.key});

  @override
  ConsumerState<ActiveDeliveryScreen> createState() =>
      _ActiveDeliveryScreenState();
}

class _ActiveDeliveryScreenState extends ConsumerState<ActiveDeliveryScreen> {
  /// Ya se re-verificó el estado "ruta terminada" con un refresco. Evita un
  /// bucle de refrescos y que se pida de más: un solo fetch por episodio
  /// "terminada".
  bool _reverifiedFinish = false;

  @override
  Widget build(BuildContext context) {
    return DriverVehicleGate(
      title: 'Entrega en curso',
      immersive: true,
      builder: (context, vehicleId) {
        final route = ref.watch(driverRouteProvider);
        // Lo resuelto en este teléfono (POD/fallida encolados sin señal) hace
        // avanzar la entrega sin esperar a que el backend se entere.
        final settled = ref.watch(locallySettledStopsProvider);
        return AsyncValueView<DriverRoute>(
          value: route,
          onRetry: () => ref.invalidate(driverRouteProvider),
          data: (data) {
            final skipped = ref.watch(locallySkippedStopsProvider);
            final stop = currentStopOf(data, settled, skipped);
            if (stop == null) {
              // La ruta PARECE terminada. Puede ser un estado STALE: el prefetch
              // del inicio cacheó un fetch transitorio del backend (sin parada
              // pendiente) y la pantalla mostraba "Sin entregas" hasta recargar
              // a mano. Se re-verifica UNA sola vez con un refresco en segundo
              // plano (un fetch, solo al verse terminada) antes de darla por
              // terminada. Si tras el refresco sigue sin parada, es real.
              if (!_reverifiedFinish) {
                _reverifiedFinish = true;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) ref.invalidate(driverRouteProvider);
                });
              }
              return _RouteFinished(route: data);
            }
            // Hay parada en curso: re-armar el chequeo para el próximo episodio.
            _reverifiedFinish = false;
            return _ActiveDelivery(route: data, stop: stop);
          },
        );
      },
    );
  }
}

class _ActiveDelivery extends ConsumerWidget {
  const _ActiveDelivery({required this.route, required this.stop});

  final DriverRoute route;
  final DriverRouteStop stop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Esta pantalla NO mira el GPS: solo el mapa (camión) y la tarjeta de
    // estado (lo que falta) se reconstruyen con cada fix; la hoja, los botones
    // y el pie quedan quietos.
    final topInset = MediaQuery.paddingOf(context).top;
    // Importante: este árbol NO observa la posición en vivo. El fix del GPS
    // llega cada segundo y sólo debe reconstruir la tarjeta de estado (y el
    // mapa, que observa el fix por su cuenta); si lo observáramos acá se
    // reconstruirían también la hoja deslizable y la barra de acciones en cada
    // emisión, saturando la CPU.
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: DeliveryMap(route: route, stop: stop),
              ),
              // Efecto invisible: reporta la llegada por geocerca UNA vez al
              // entrar en el radio server-driven de la parada en curso. Va
              // POSICIONADO en una esquina de 0×0 a propósito: como hijo SUELTO
              // (sin posicionar) del Stack interfería con el hit-test de los
              // botones flotantes del mapa (zoom, seguir, "Ayuda"), que dejaban
              // de recibir el toque. Posicionado y de tamaño cero no pinta, no
              // ocupa espacio y no toca; solo escucha el GPS para el POST.
              Positioned(
                left: 0,
                top: 0,
                width: 0,
                height: 0,
                child: AutoArrivalReporter(route: route, stop: stop),
              ),
              Positioned(
                top: topInset + 8,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        // "X" SOLO cuando la pantalla se abrió EMPUJADA (se puede
                        // volver atrás). Como pestaña central del inicio
                        // (seguimiento del chofer) NO se muestra: la salida es la
                        // barra de navegación, y una "X" ahí confundía.
                        if (Navigator.of(context).canPop())
                          MapRoundButton(
                            tooltip: 'Cerrar',
                            icon: AppIcon.close,
                            onPressed: () => _closeOrHome(context, ref),
                          ),
                        const Spacer(),
                        // "Ayuda" a la DERECHA (llamar, navegar, reportar).
                        MapPillButton(
                          icon: AppIcon.support,
                          label: 'Ayuda',
                          onPressed: () =>
                              showDeliveryHelpSheet(context, ref, stop: stop),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    RepaintBoundary(
                      child: _LiveStatusCard(route: route, stop: stop),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        DeliveryActionsBar(stop: stop),
      ],
    );
  }
}

/// Tarjeta de estado que sí observa la posición en vivo: es el único widget que
/// se reconstruye con cada fix del GPS para recalcular lo que falta a la parada.
/// Aislarla evita reconstruir el mapa padre, la hoja y la barra de acciones.
class _LiveStatusCard extends ConsumerStatefulWidget {
  const _LiveStatusCard({required this.route, required this.stop});

  final DriverRoute route;
  final DriverRouteStop stop;

  @override
  ConsumerState<_LiveStatusCard> createState() => _LiveStatusCardState();
}

class _LiveStatusCardState extends ConsumerState<_LiveStatusCard> {
  /// Avance del tramo hacia la parada en curso (ver [LegProgress]).
  final LegProgress _leg = LegProgress();

  @override
  Widget build(BuildContext context) {
    final route = widget.route;
    final stop = widget.stop;
    final fix = ref.watch(deliveryDriverFixProvider).value;
    var remaining = remainingToStop(route, stop, fix);
    // Fuera de ruta: manda la verdad del backend (misma que ve el supervisor,
    // con histéresis) cuando la informa; si no (sin deploy), la medición local.
    final backendOffRoute = route.offRoute;
    if (remaining != null && backendOffRoute != null) {
      remaining = remaining.withOffRoute(backendOffRoute);
    }
    // Avance item por item (incluye lo resuelto en este teléfono): misma fuente
    // que el resumen y la lista, para que la barra no se contradiga.
    final settled = ref.watch(locallySettledStopsProvider);
    final progress = RouteProgress.of(route, settled);
    return DeliveryStatusCard(
      route: route,
      stop: stop,
      progress: progress,
      remaining: remaining,
      legFraction: _leg.sample(
        stopId: stop.id,
        remaining: remaining,
        now: DateTime.now(),
      ),
    );
  }
}

/// Avance del TRAMO hacia la parada en curso, de 0 a 1, para pintar su tramo
/// de la barra a medida que el camión se acerca.
///
/// - El 100 % del tramo es la mayor distancia vista hacia ESA parada (la del
///   primer fix, salvo que el camión se aleje): no hace falta otro dato ni otra
///   llamada al backend, sale del mismo cálculo de "Faltan X km".
/// - Se MUESTREA como mucho cada [interval] (10 s): el GPS llega cada segundo y
///   mover la barra en cada fix se vería nerviosa; entre muestras la barra anima
///   suave hasta el nuevo valor.
/// - Nunca retrocede (un salto de GPS no despinta lo ya avanzado) y se reinicia
///   al cambiar de parada.
class LegProgress {
  LegProgress({this.interval = const Duration(seconds: 10)});

  final Duration interval;

  String? _stopId;
  double? _startMeters;
  double _fraction = 0;
  DateTime? _sampledAt;

  double sample({
    required String stopId,
    required RemainingEstimate? remaining,
    required DateTime now,
  }) {
    if (_stopId != stopId) {
      _stopId = stopId;
      _startMeters = null;
      _fraction = 0;
      _sampledAt = null;
    }
    if (remaining == null) return _fraction;
    final meters = remaining.meters;
    final start = _startMeters;
    if (start == null || meters > start) _startMeters = meters;
    // Dentro de la geocerca: tramo completo ya, sin esperar la próxima muestra.
    if (arrivedAtStop(remaining)) {
      _sampledAt = now;
      return _fraction = 1;
    }
    final at = _sampledAt;
    if (at != null && now.difference(at) < interval) return _fraction;
    _sampledAt = now;
    final total = _startMeters!;
    if (total <= 0) return _fraction;
    final next = (1 - meters / total).clamp(0.0, 1.0).toDouble();
    if (next > _fraction) _fraction = next;
    return _fraction;
  }
}

/// Sin paradas pendientes: ruta del día terminada.
class _RouteFinished extends ConsumerWidget {
  const _RouteFinished({required this.route});

  final DriverRoute route;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Column(
        children: [
          // "X" solo si se abrió empujada (no como pestaña central del inicio),
          // consistente con la entrega en curso.
          if (Navigator.of(context).canPop())
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: MapRoundButton(
                  tooltip: 'Cerrar',
                  icon: AppIcon.close,
                  onPressed: () => _closeOrHome(context, ref),
                ),
              ),
            ),
          Expanded(
            child: EmptyState(
              icon: AppIcon.deliverScan,
              title: route.stops.isEmpty
                  ? 'Sin entregas asignadas'
                  : 'Ruta completada',
              message: route.stops.isEmpty
                  ? 'Todavía no tenés paradas para hoy.'
                  : 'Atendiste las ${route.totalStops} paradas del día.',
              action: OutlinedButton.icon(
                onPressed: () => context.push('/driver/route'),
                icon: const AnimatedAppIcon(AppIcon.map),
                label: const Text('Ver ruta del día'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
