import 'package:flutter/material.dart';

import '../../../core/api/export.dart';
import '../../../core/icons/icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pill_tone.dart';
import 'stop_detail_screen.dart';

/// Etiqueta en español del estado de la ruta del día.
String routeStatusLabel(DriverRouteStatus status) => switch (status) {
  DriverRouteStatus.planned => 'Planificada',
  DriverRouteStatus.inProgress => 'En curso',
  DriverRouteStatus.completed => 'Completada',
  _ => 'Ruta',
};

/// Color del marcador/avatar según el estado de la parada.
///
/// `SKIPPED` (parada saltada) y `PARTIALLY_DELIVERED` del backend caen hoy en el
/// default (el enum generado todavía no los trae: se tipan con el próximo regen,
/// ahí se les da caso propio). `RESCHEDULED` = reprogramada (se entrega otro día).
Color stopColor(DriverRouteStopStatus status) => switch (status) {
  DriverRouteStopStatus.completed => AppColors.success,
  DriverRouteStopStatus.failed => AppColors.danger,
  DriverRouteStopStatus.rescheduled => AppColors.warning,
  DriverRouteStopStatus.pending => AppColors.info,
  _ => const Color(0xFF607080),
};

/// Etiqueta en español del estado de la parada.
String stopStatusLabel(DriverRouteStopStatus status) => switch (status) {
  DriverRouteStopStatus.completed => 'Entregada',
  DriverRouteStopStatus.failed => 'Fallida',
  DriverRouteStopStatus.rescheduled => 'Reprogramada',
  DriverRouteStopStatus.pending => 'Pendiente',
  _ => 'Parada',
};

/// Tono del chip según el estado de la parada.
PillTone stopTone(DriverRouteStopStatus status) => switch (status) {
  DriverRouteStopStatus.completed => PillTone.success,
  DriverRouteStopStatus.failed => PillTone.danger,
  DriverRouteStopStatus.rescheduled => PillTone.warning,
  DriverRouteStopStatus.pending => PillTone.info,
  _ => PillTone.neutral,
};

/// Ícono animado DisTrack del estado de una parada (marcador en el mapa y
/// badge en las tarjetas): entregada = tilde, fallida = error, reprogramada =
/// reloj, pendiente/otro = pin de ubicación.
AppIcon stopAppIcon(DriverRouteStopStatus status) => switch (status) {
  DriverRouteStopStatus.completed => AppIcon.success,
  DriverRouteStopStatus.failed => AppIcon.error,
  DriverRouteStopStatus.rescheduled => AppIcon.pending,
  DriverRouteStopStatus.pending => AppIcon.place,
  _ => AppIcon.place,
};

/// Abre el detalle de una parada.
void openStopDetail(BuildContext context, DriverRouteStop stop) {
  Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => StopDetailScreen(stop: stop)));
}
