import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/api/export.dart';
import '../../../../../core/location/gps_fix.dart';
import '../../../../../core/remote_config/remote_config_controller.dart';
import '../../controllers/arrival_reporter.dart';
import 'delivery_map.dart'
    show deliveryDriverFixProvider, plausibleDriverFix, remainingToStop;
import 'delivery_status_card.dart' show arrivedAtStop;

/// Efecto invisible: cuando el camión ENTRA por primera vez en la geocerca de la
/// parada en curso, encola UNA vez el reporte de llegada automático
/// (`source: geofence`). El dedup por parada vive en `reportedArrivalsProvider`,
/// así que sobrevive a las reconstrucciones del árbol (el mapa/tarjeta se
/// reconstruyen con cada fix). El radio de la geocerca es server-driven
/// (`arrivalRadiusMetersProvider`); no se usa el 60 m fijo para la DECISIÓN de
/// llegada. No pelea con la lógica de progreso/hint: solo agrega el POST.
class AutoArrivalReporter extends ConsumerWidget {
  const AutoArrivalReporter({
    super.key,
    required this.route,
    required this.stop,
  });

  final DriverRoute route;
  final DriverRouteStop stop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final radius = ref.watch(arrivalRadiusMetersProvider);
    ref.listen<AsyncValue<GpsFix?>>(deliveryDriverFixProvider, (_, next) {
      final remaining = remainingToStop(route, stop, next.value);
      if (remaining == null) return;
      // Radio server-driven en la decisión de llegada (no el 60 m fijo).
      if (!arrivedAtStop(remaining, radiusMeters: radius)) return;
      reportGeofenceArrivalOnce(
        ref,
        stop: stop,
        fix: plausibleDriverFix(route, next.value),
      );
    });
    return const SizedBox.shrink();
  }
}
