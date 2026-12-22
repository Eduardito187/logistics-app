/// Estado de una orden de servicio técnico (OLA 5.1 del backend).
///
/// El backend solo expone en la app las transiciones `on-site` y `resolve`;
/// `rescheduled`/`cancelled` existen como estado pero no se fijan desde la app.
enum ServiceOrderStatus {
  scheduled('scheduled', 'Programada'),
  onSite('on_site', 'En sitio'),
  resolved('resolved', 'Resuelta'),
  rescheduled('rescheduled', 'Reprogramada'),
  cancelled('cancelled', 'Cancelada'),

  /// Valor no reconocido (compatibilidad hacia adelante).
  unknown('', 'Sin estado');

  const ServiceOrderStatus(this.code, this.label);

  /// Código estable que viaja al/del backend.
  final String code;

  /// Texto en español para la UI.
  final String label;

  static ServiceOrderStatus fromJson(Object? value) {
    final raw = value is String ? value.trim() : '';
    for (final status in values) {
      if (status.code == raw) return status;
    }
    return unknown;
  }
}
