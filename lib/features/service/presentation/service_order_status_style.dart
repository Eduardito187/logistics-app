import '../../../core/icons/icons.dart';
import '../../../core/widgets/pill_tone.dart';
import '../domain/service_order.dart';
import '../domain/service_order_status.dart';

/// Tono de la pastilla de estado de una orden de servicio.
PillTone serviceStatusTone(ServiceOrderStatus status) => switch (status) {
  ServiceOrderStatus.scheduled => PillTone.info,
  ServiceOrderStatus.onSite => PillTone.warning,
  ServiceOrderStatus.resolved => PillTone.success,
  ServiceOrderStatus.rescheduled => PillTone.warning,
  ServiceOrderStatus.cancelled => PillTone.neutral,
  ServiceOrderStatus.unknown => PillTone.neutral,
};

/// Ícono de la pastilla de estado de una orden de servicio.
AppIcon serviceStatusIcon(ServiceOrderStatus status) => switch (status) {
  ServiceOrderStatus.scheduled => AppIcon.myDay,
  ServiceOrderStatus.onSite => AppIcon.place,
  ServiceOrderStatus.resolved => AppIcon.success,
  ServiceOrderStatus.rescheduled => AppIcon.myDay,
  ServiceOrderStatus.cancelled => AppIcon.cancel,
  ServiceOrderStatus.unknown => AppIcon.pending,
};

/// Fecha y franja de la visita en una línea legible ("22/12 · 09:00-12:00").
/// Si la fecha no se puede interpretar, se muestra tal cual la manda el backend.
String serviceScheduleText(ServiceOrder order) {
  final date = _formatDate(order.scheduledDate);
  final window = order.window.trim();
  if (date.isEmpty) return window;
  return window.isEmpty ? date : '$date · $window';
}

String _formatDate(String raw) {
  final value = raw.trim();
  if (value.isEmpty) return '';
  final parsed = DateTime.tryParse(value);
  if (parsed == null) return value;
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(parsed.day)}/${two(parsed.month)}';
}
