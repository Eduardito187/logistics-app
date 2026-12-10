import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/models/daily_kpis.dart';
import '../../../../core/api/models/shipment_summary.dart';
import '../../data/repositories/shipment_actions_repository_impl.dart';
import '../daily_board.dart';
import '../repositories/shipment_actions_repository.dart';

/// Query: tablero de KPIs del día. Pide los KPIs operativos y el resumen de
/// envíos **en paralelo** (un solo RTT por apertura) y los agrega en
/// [DailyBoard].
class GetDailyBoard {
  const GetDailyBoard(this._repo);

  final ShipmentActionsRepository _repo;

  /// `Future.wait` con `eagerError` para relanzar el primer fallo tal cual
  /// (ApiException con su mensaje en español), no envuelto en ParallelWaitError.
  Future<DailyBoard> call({DateTime? date}) async {
    final results = await Future.wait<Object>([
      _repo.getDailyKpis(date: date),
      _repo.getShipmentSummary(date: date),
    ], eagerError: true);
    return DailyBoard(
      kpis: results[0] as DailyKpis,
      summary: results[1] as ShipmentSummary,
    );
  }
}

final getDailyBoardProvider = Provider<GetDailyBoard>(
  (ref) => GetDailyBoard(ref.watch(shipmentActionsRepositoryProvider)),
);
