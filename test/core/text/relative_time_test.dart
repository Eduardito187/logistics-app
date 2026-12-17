import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/text/relative_time.dart';

// Fecha relativa en español, corta y llana, para la bandeja de avisos.

void main() {
  final now = DateTime(2026, 12, 17, 12, 0);

  test('menos de un minuto = Ahora', () {
    expect(
      relativeTimeEs(now.subtract(const Duration(seconds: 30)), now: now),
      'Ahora',
    );
  });

  test('futuro (reloj desfasado) = Ahora, nunca "en N min"', () {
    expect(
      relativeTimeEs(now.add(const Duration(minutes: 5)), now: now),
      'Ahora',
    );
  });

  test('minutos', () {
    expect(
      relativeTimeEs(now.subtract(const Duration(minutes: 5)), now: now),
      'hace 5 min',
    );
  });

  test('horas: singular y plural', () {
    expect(
      relativeTimeEs(now.subtract(const Duration(hours: 1)), now: now),
      'hace 1 hora',
    );
    expect(
      relativeTimeEs(now.subtract(const Duration(hours: 3)), now: now),
      'hace 3 horas',
    );
  });

  test('ayer', () {
    expect(
      relativeTimeEs(now.subtract(const Duration(days: 1)), now: now),
      'ayer',
    );
  });

  test('días dentro de la semana', () {
    expect(
      relativeTimeEs(now.subtract(const Duration(days: 3)), now: now),
      'hace 3 días',
    );
  });

  test('más de una semana, mismo año = d/m', () {
    expect(relativeTimeEs(DateTime(2026, 11, 2, 9), now: now), '2/11');
  });

  test('otro año incluye el año', () {
    expect(relativeTimeEs(DateTime(2025, 12, 1, 9), now: now), '1/12/2025');
  });
}
