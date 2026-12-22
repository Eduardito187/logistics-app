/// Tipo de trabajo de una orden de servicio técnico.
enum ServiceOrderType {
  install('install', 'Instalación'),
  deliver('deliver', 'Entrega'),
  dispatch('dispatch', 'Despacho'),
  repair('repair', 'Reparación'),

  /// Valor no reconocido (compatibilidad hacia adelante).
  unknown('', 'Servicio');

  const ServiceOrderType(this.code, this.label);

  /// Código estable que viaja del backend.
  final String code;

  /// Texto en español para la UI.
  final String label;

  static ServiceOrderType fromJson(Object? value) {
    final raw = value is String ? value.trim() : '';
    for (final type in values) {
      if (type.code == raw) return type;
    }
    return unknown;
  }
}
