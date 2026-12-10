import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'plans_date_notifier.dart';

/// Normaliza una fecha a solo año/mes/día (sin hora).
DateTime _dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

/// Fecha seleccionada para el tablero de KPIs. Arranca en hoy (día de negocio
/// local, America/La_Paz en producción). Independiente de la fecha de los
/// planes: mirar los KPIs de otro día no mueve el listado de rutas.
class KpisDateNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => _dateOnly(ref.watch(plansClockProvider)());

  void select(DateTime date) => state = _dateOnly(date);
}

final kpisDateProvider = NotifierProvider<KpisDateNotifier, DateTime>(
  KpisDateNotifier.new,
);
