/// Oculta identificadores internos (UUID) en la UI. El dueño NUNCA quiere ver
/// un UUID en pantalla. Algunos pedidos traen el UUID del envío como
/// `order_reference` (dispatcher OMS→logística); esos se tratan como si no
/// hubiera una referencia legible.
library;

/// Patrón de UUID (8-4-4-4-12 hex).
final RegExp _uuidPattern = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-'
  r'[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

/// `true` si [value] parece un UUID (no es un código legible para mostrar).
bool looksLikeUuid(String? value) =>
    value != null && _uuidPattern.hasMatch(value.trim());

/// Referencia de pedido LEGIBLE, o `null` si no hay o si es un UUID (que no se
/// muestra). Úsese cuando NO queremos pintar nada en vez de un UUID (p. ej. el
/// nombre de una parada cae a "Parada N", no a un identificador interno).
String? readableOrderReference(String? orderReference) =>
    orderReference == null ||
        orderReference.trim().isEmpty ||
        looksLikeUuid(orderReference)
    ? null
    : orderReference;

/// Código de pedido para MOSTRARLE al chofer (para que SEPA qué pedido es).
///
/// - Si la referencia es legible (código real del backend), se muestra tal cual.
/// - Si el backend mandó el **UUID** del envío como `order_reference` (su
///   estado actual), se muestra un **código corto** legible: `#` + los últimos
///   6 caracteres hex en mayúsculas (p. ej. `#057C7E`). Así el chofer tiene un
///   identificador para reconocer/leer por teléfono, sin ver el UUID entero.
/// - `null` si no hay ninguna referencia.
///
/// Pendiente del backend: mandar el NÚMERO DE PEDIDO real (OMS/SAP) en
/// `order_reference`, no el UUID. Mientras tanto, esto evita el UUID a la vista
/// y le da algo con qué identificar el pedido.
String? orderCodeLabel(String? reference) {
  final value = reference?.trim();
  if (value == null || value.isEmpty) return null;
  if (!looksLikeUuid(value)) return value;
  final hex = value.replaceAll('-', '');
  return '#${hex.substring(hex.length - 6).toUpperCase()}';
}

/// Primer código MOSTRABLE entre [references] (prioriza los legibles reales; si
/// solo hay UUIDs, el código corto del primero). Útil cuando hay más de una
/// fuente (p. ej. la parada y el envío).
String? firstOrderCode(List<String?> references) {
  for (final r in references) {
    final readable = readableOrderReference(r);
    if (readable != null) return readable;
  }
  for (final r in references) {
    final code = orderCodeLabel(r);
    if (code != null) return code;
  }
  return null;
}
