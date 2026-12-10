/// Nivel de servicio de un envío (prioridad comprometida con el cliente).
///
/// El backend lo recibe/devuelve como string (`standard|express|same_day`); el
/// cliente generado no tiene este enum, así que vive acá, en el dominio del
/// supervisor. [api] es el valor exacto que espera el endpoint; [label] es el
/// texto en español para la UI.
enum ServiceLevel {
  standard('standard', 'Estándar'),
  express('express', 'Exprés'),
  sameDay('same_day', 'Mismo día');

  const ServiceLevel(this.api, this.label);

  /// Valor tal cual lo espera/devuelve el backend.
  final String api;

  /// Etiqueta en español para la UI.
  final String label;

  /// Nivel a partir del valor del backend; `standard` si no se reconoce (es el
  /// default del contrato) para nunca quedar sin selección.
  static ServiceLevel fromApi(String? value) => values.firstWhere(
    (level) => level.api == value,
    orElse: () => ServiceLevel.standard,
  );
}
