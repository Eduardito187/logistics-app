import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/async_value_view.dart';
import '../domain/daily_board.dart';
import 'controllers/kpis_controllers.dart';
import 'widgets/kpis_body.dart';
import 'widgets/kpis_date_bar.dart';

/// Tablero de KPIs del día: indicadores operativos (`kpis/daily`) y resumen de
/// envíos (`shipments/summary`), con selector de fecha. Para oficina
/// (supervisor / administrador / planificador); el backend acota el alcance por
/// rol y responde 403 cuando no corresponde (se muestra como mensaje amable).
class SupervisorKpisScreen extends ConsumerWidget {
  const SupervisorKpisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(dailyBoardProvider);
    final date = ref.watch(kpisDateProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('KPIs del día')),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(dailyBoardProvider),
        child: Column(
          children: [
            KpisDateBar(date: date),
            Expanded(
              child: AsyncValueView<DailyBoard>(
                value: board,
                onRetry: () => ref.invalidate(dailyBoardProvider),
                data: (data) => KpisBody(board: data, date: date),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
