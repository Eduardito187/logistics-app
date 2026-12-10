import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/features/supervisor/domain/usecases/get_daily_board.dart';

import '../support/fake_shipment_actions_repository.dart';
import '../support/shipment_actions_fixtures.dart';

void main() {
  test('agrega KPIs y resumen del mismo día', () async {
    final repo = FakeShipmentActionsRepository()
      ..kpis = dailyKpis()
      ..summary = shipmentSummary();
    final date = DateTime(2026, 12, 9);

    final board = await GetDailyBoard(repo).call(date: date);

    expect(board.kpis.delivered, 14);
    expect(board.summary.activePlans, 4);
    expect(repo.lastKpisDate, date);
    expect(repo.lastSummaryDate, date);
  });

  test('las dos lecturas salen en paralelo', () async {
    final gate = Completer<void>();
    final repo = FakeShipmentActionsRepository()
      ..kpis = dailyKpis()
      ..summary = shipmentSummary()
      ..boardGate = gate.future;

    final future = GetDailyBoard(repo).call();
    await Future<void>.delayed(Duration.zero);

    // Ambas quedaron en vuelo a la vez antes de completar el gate.
    expect(repo.kpisCalls, 1);
    expect(repo.summaryCalls, 1);
    gate.complete();
    await future;
  });

  test('relanza el primer error tal cual (no ParallelWaitError)', () async {
    final repo = FakeShipmentActionsRepository()
      ..summary = shipmentSummary()
      ..kpisError = const ApiException(status: 403, title: 'Sin permiso');

    expect(() => GetDailyBoard(repo).call(), throwsA(isA<ApiException>()));
  });
}
