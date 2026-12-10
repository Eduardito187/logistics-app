import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/session.dart';
import '../../../../core/performance/cache_for.dart';
import '../../../../core/realtime/realtime_refresh.dart';
import '../../../../core/realtime/realtime_bus.dart';
import '../../domain/daily_board.dart';
import '../../domain/usecases/get_daily_board.dart';
import 'kpis_date_notifier.dart';

// Se reexporta el notifier de fecha para no multiplicar imports en la pantalla.
export 'kpis_date_notifier.dart';

/// Tablero de KPIs del día seleccionado: KPIs operativos + resumen de envíos.
///
/// Caché corta atada a la sesión (entrar y salir no repite los requests; otro
/// usuario dentro del plazo no ve datos del anterior) y refresco en tiempo real
/// cuando llega un evento del tablero del día.
final dailyBoardProvider = FutureProvider.autoDispose<DailyBoard>((ref) {
  ref.cacheFor(CacheTtl.short);
  ref.watch(sessionProvider.select((s) => (s?.token, s?.userName)));
  final date = ref.watch(kpisDateProvider);
  // EN TIEMPO REAL: los números del día se mueven con cada entrega o alerta.
  ref.refreshOnRealtime(
    RealtimeTopic.operations,
    const {'dashboard.updated', 'alerts.updated'},
    when: (data) {
      final raw = data['plan_date'];
      if (raw is! String || raw.length < 10) return true;
      final day = DateTime.tryParse(raw.substring(0, 10));
      return day == null ||
          (day.year == date.year &&
              day.month == date.month &&
              day.day == date.day);
    },
  );
  return ref.watch(getDailyBoardProvider)(date: date);
});
