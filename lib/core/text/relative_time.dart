/// Fecha en lenguaje llano y corto, en español, para gente que no quiere leer
/// un timestamp: "Ahora", "hace 5 min", "hace 2 h", "ayer", "hace 3 días".
///
/// Más viejo que una semana cae a una fecha corta (d/m). Pensado para la
/// bandeja de avisos y cualquier lista donde importe "qué tan reciente es".
library;

/// Devuelve [when] relativo a [now] (por defecto, el reloj del sistema).
///
/// Fechas futuras (reloj desfasado) se tratan como "Ahora": nunca "en N min".
String relativeTimeEs(DateTime when, {DateTime? now}) {
  final current = now ?? DateTime.now();
  final diff = current.difference(when);

  if (diff.inSeconds < 60) return 'Ahora';
  if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
  if (diff.inHours < 24) {
    final h = diff.inHours;
    return 'hace $h ${h == 1 ? 'hora' : 'horas'}';
  }
  if (diff.inDays == 1) return 'ayer';
  if (diff.inDays < 7) return 'hace ${diff.inDays} días';

  // Más de una semana: fecha corta d/m (sin año si es el mismo).
  final sameYear = when.year == current.year;
  final dm = '${when.day}/${when.month}';
  return sameYear ? dm : '$dm/${when.year}';
}
