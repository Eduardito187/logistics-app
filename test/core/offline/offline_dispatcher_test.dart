import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/clients/execution_client.dart';
import 'package:logistics_app/core/api/clients/telemetry_client.dart';
import 'package:logistics_app/core/api/clients/tracking_client.dart';
import 'package:logistics_app/core/api/logistics_api.dart';
import 'package:logistics_app/core/api/models/app_deliveries_shipment_id_carrier_handoff_request_body.dart';
import 'package:logistics_app/core/api/models/app_telemetry_pings_request_body.dart';
import 'package:logistics_app/core/api/models/app_vehicles_vehicle_id_incidents_request_body.dart';
import 'package:logistics_app/core/api/models/node_reception_request.dart';
import 'package:logistics_app/core/api/models/preparation_scan_request.dart';
import 'package:logistics_app/core/api/models/proof_of_delivery_request.dart';
import 'package:logistics_app/core/api/models/receive_unit_at_node_request.dart';
import 'package:logistics_app/core/api/models/scan_request.dart';
import 'package:logistics_app/core/api/models/stop_arrived_request.dart';
import 'package:logistics_app/core/api/models/truck_position_input.dart';
import 'package:logistics_app/core/api/models/unload_scan_request.dart';
import 'package:logistics_app/core/offline/offline_dispatcher.dart';

/// Registra la última invocación. Cada cliente falso, tras registrar, lanza un
/// DioException (vía `Future<Never>.error`, que casa con cualquier tipo de
/// retorno) para no tener que construir respuestas tipadas.
class _Recorder {
  Symbol? member;
  Map<Symbol, Object?> named = const {};
}

final _boom = DioException(requestOptions: RequestOptions(path: '/x'));

class _RecordingExecution implements ExecutionClient {
  _RecordingExecution(this._rec);
  final _Recorder _rec;
  @override
  dynamic noSuchMethod(Invocation i) {
    _rec.member = i.memberName;
    _rec.named = i.namedArguments;
    return Future<Never>.error(_boom);
  }
}

class _RecordingTracking implements TrackingClient {
  _RecordingTracking(this._rec);
  final _Recorder _rec;
  @override
  dynamic noSuchMethod(Invocation i) {
    _rec.member = i.memberName;
    _rec.named = i.namedArguments;
    return Future<Never>.error(_boom);
  }
}

class _RecordingTelemetry implements TelemetryClient {
  _RecordingTelemetry(this._rec);
  final _Recorder _rec;
  @override
  dynamic noSuchMethod(Invocation i) {
    _rec.member = i.memberName;
    _rec.named = i.namedArguments;
    return Future<Never>.error(_boom);
  }
}

class _RecordingApi extends LogisticsApi {
  _RecordingApi(this.execRec, this.trackRec, this.telemetryRec) : super(Dio());
  final _Recorder execRec;
  final _Recorder trackRec;
  final _Recorder telemetryRec;
  @override
  ExecutionClient get execution => _RecordingExecution(execRec);
  @override
  TrackingClient get tracking => _RecordingTracking(trackRec);
  @override
  TelemetryClient get telemetry => _RecordingTelemetry(telemetryRec);
}

Map<String, Object?> _scanBase() => {
  'shipment_id': 's1',
  'unit_id': 'u1',
  'lat': -16.5,
  'lng': -68.1,
  'occurred_at': '2026-10-15T12:00:00.000Z',
};

void main() {
  late _Recorder execRec;
  late _Recorder trackRec;
  late _Recorder telemetryRec;
  late _RecordingApi api;
  // Dio directo para los handlers cuyo contrato aún no está en el cliente
  // generado (p. ej. recordFailedDelivery). Captura la request y la rechaza con
  // un DioException, así `run` sigue viendo un DioException para cualquier kind.
  late Dio dio;
  RequestOptions? capturedRequest;

  setUp(() {
    execRec = _Recorder();
    trackRec = _Recorder();
    telemetryRec = _Recorder();
    api = _RecordingApi(execRec, trackRec, telemetryRec);
    capturedRequest = null;
    dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            capturedRequest = options;
            handler.reject(DioException(requestOptions: options));
          },
        ),
      );
  });

  /// Corre el handler de [kind] con [payload] y espera a que (tras registrar)
  /// propague el DioException del doble.
  Future<void> run(String kind, Map<String, Object?> payload) async {
    await expectLater(
      offlineHandlers[kind]!(api, dio, 'KEY-1', payload),
      throwsA(isA<DioException>()),
    );
  }

  group('offlineHandlers — contrato del mapa', () {
    test('contiene exactamente las claves esperadas', () {
      expect(offlineHandlers.keys.toSet(), {
        'recordPreparationScan',
        'recordLoadScan',
        'recordUnloadScan',
        'recordStoreDrop',
        'recordFailedDelivery',
        'recordProofOfDelivery',
        'markStopArrived',
        'skipStop',
        'unskipStop',
        'resolveDeliveryFailure',
        'carrierHandoff',
        'customerPickupOwnVehicle',
        'markServiceOnSite',
        'resolveServiceOrder',
        'reportVehicleIncident',
        'reportDeliveryIssue',
        'updateDevicePushToken',
        'ingestTruckPosition',
        'recordVehiclePings',
        'recordNodeReception',
        'receiveUnitAtNode',
      });
    });

    test('un kind inexistente no está en el mapa', () {
      expect(offlineHandlers['noExiste'], isNull);
    });
  });

  group('cada kind mapea al método correcto del cliente', () {
    test(
      'recordLoadScan → execution.recordLoadScan(ScanRequest, key)',
      () async {
        await run('recordLoadScan', _scanBase());
        expect(execRec.member, #recordLoadScan);
        expect(execRec.named[#body], isA<ScanRequest>());
        expect(execRec.named[#idempotencyKey], 'KEY-1');
      },
    );

    test(
      'recordUnloadScan → execution.recordUnloadScan(UnloadScanRequest)',
      () async {
        await run('recordUnloadScan', {..._scanBase(), 'node_id': 'n1'});
        expect(execRec.member, #recordUnloadScan);
        expect(execRec.named[#body], isA<UnloadScanRequest>());
        expect(execRec.named[#idempotencyKey], 'KEY-1');
      },
    );

    test('recordPreparationScan → execution.recordPreparationScan', () async {
      await run('recordPreparationScan', {..._scanBase(), 'vehicle_id': 'v1'});
      expect(execRec.member, #recordPreparationScan);
      expect(execRec.named[#body], isA<PreparationScanRequest>());
      expect(execRec.named[#idempotencyKey], 'KEY-1');
    });

    test(
      'recordFailedDelivery → POST /app/deliveries/failed (Dio directo)',
      () async {
        // `reason` es un CÓDIGO libre (puede ser un motivo que creó el admin,
        // fuera del enum generado) + `note` opcional. Por eso va por Dio directo.
        await run('recordFailedDelivery', {
          ..._scanBase(),
          'reason': 'ZONA_INSEGURA',
          'note': 'calle cerrada',
        });
        expect(capturedRequest, isNotNull);
        expect(capturedRequest!.path, '/app/deliveries/failed');
        final data = capturedRequest!.data as Map<String, Object?>;
        expect(data['reason'], 'ZONA_INSEGURA');
        expect(data['note'], 'calle cerrada');
        expect(capturedRequest!.headers['Idempotency-Key'], 'KEY-1');
      },
    );

    test('recordProofOfDelivery → execution.recordProofOfDelivery', () async {
      await run('recordProofOfDelivery', {
        ..._scanBase(),
        'confirmation': 'OK',
      });
      expect(execRec.member, #recordProofOfDelivery);
      expect(execRec.named[#body], isA<ProofOfDeliveryRequest>());
      expect(execRec.named[#idempotencyKey], 'KEY-1');
    });

    test(
      'recordProofOfDelivery con COD → POST crudo por Dio directo (payment)',
      () async {
        // Con `payment` el POD va por Dio directo al MISMO endpoint (el DTO
        // generado no modela `payment`); sin COD iría por el cliente generado.
        await run('recordProofOfDelivery', {
          ..._scanBase(),
          'confirmation': 'OK',
          'payment': {
            'method': 'cash',
            'amount_cents': 15000,
            'currency': 'BOB',
          },
        });
        expect(capturedRequest, isNotNull);
        expect(capturedRequest!.path, '/app/deliveries/proof-of-delivery');
        final data = capturedRequest!.data as Map<String, Object?>;
        expect(data['payment'], {
          'method': 'cash',
          'amount_cents': 15000,
          'currency': 'BOB',
        });
        expect(capturedRequest!.headers['Idempotency-Key'], 'KEY-1');
        // No tocó el cliente generado en este camino.
        expect(execRec.member, isNull);
      },
    );

    test(
      'markStopArrived → execution.markStopArrived con @shipmentId',
      () async {
        await run('markStopArrived', {
          '@shipmentId': 'sh-1',
          'source': 'geofence',
          'occurred_at': '2026-10-15T12:00:00.000Z',
          'lat': -16.5,
          'lng': -68.1,
        });
        expect(execRec.member, #markStopArrived);
        expect(execRec.named[#shipmentId], 'sh-1');
        expect(execRec.named[#body], isA<StopArrivedRequest>());
        expect(execRec.named[#idempotencyKey], 'KEY-1');
      },
    );

    test('skipStop → POST /app/deliveries/{id}/skip (Dio directo)', () async {
      await run('skipStop', {
        '@shipmentId': 'sh-1',
        'occurred_at': '2026-10-15T12:00:00.000Z',
        'reason': 'Cliente ausente',
      });
      expect(capturedRequest!.path, '/app/deliveries/sh-1/skip');
      final data = capturedRequest!.data as Map<String, Object?>;
      expect(data['reason'], 'Cliente ausente');
      // El path param NO viaja en el body.
      expect(data.containsKey('@shipmentId'), isFalse);
      expect(capturedRequest!.headers['Idempotency-Key'], 'KEY-1');
    });

    test(
      'unskipStop → POST /app/deliveries/{id}/unskip (Dio directo)',
      () async {
        await run('unskipStop', {
          '@shipmentId': 'sh-2',
          'occurred_at': '2026-10-15T12:00:00.000Z',
        });
        expect(capturedRequest!.path, '/app/deliveries/sh-2/unskip');
        expect(capturedRequest!.headers['Idempotency-Key'], 'KEY-1');
      },
    );

    test(
      'resolveDeliveryFailure → POST /app/deliveries/{id}/resolve-failure',
      () async {
        await run('resolveDeliveryFailure', {
          '@shipmentId': 'sh-3',
          'resolution': 'RESCHEDULED',
          'target_date': '2026-10-20',
        });
        expect(capturedRequest!.path, '/app/deliveries/sh-3/resolve-failure');
        final data = capturedRequest!.data as Map<String, Object?>;
        expect(data['resolution'], 'RESCHEDULED');
        expect(data['target_date'], '2026-10-20');
        expect(data.containsKey('@shipmentId'), isFalse);
        expect(capturedRequest!.headers['Idempotency-Key'], 'KEY-1');
      },
    );

    test('carrierHandoff → execution.recordCarrierHandoff', () async {
      await run('carrierHandoff', {
        '@shipmentId': 'sh-4',
        'carrier_hub_node_id': 'node-9',
        'occurred_at': '2026-10-15T12:00:00.000Z',
      });
      expect(execRec.member, #recordCarrierHandoff);
      expect(execRec.named[#shipmentId], 'sh-4');
      final body =
          execRec.named[#body]
              as AppDeliveriesShipmentIdCarrierHandoffRequestBody;
      expect(body.carrierHubNodeId, 'node-9');
      expect(execRec.named[#idempotencyKey], 'KEY-1');
    });

    test('recordNodeReception → execution.recordNodeReception', () async {
      await run('recordNodeReception', {..._scanBase(), 'node_id': 'n1'});
      expect(execRec.member, #recordNodeReception);
      expect(execRec.named[#body], isA<NodeReceptionRequest>());
      expect(execRec.named[#idempotencyKey], 'KEY-1');
    });

    test('receiveUnitAtNode → execution.receiveUnitAtNode', () async {
      await run('receiveUnitAtNode', {
        ..._scanBase(),
        'destination_node_id': 'n2',
      });
      expect(execRec.member, #receiveUnitAtNode);
      expect(execRec.named[#body], isA<ReceiveUnitAtNodeRequest>());
      expect(execRec.named[#idempotencyKey], 'KEY-1');
    });

    test(
      'reportVehicleIncident → execution.reportVehicleIncident con @vehicleId',
      () async {
        await run('reportVehicleIncident', {
          '@vehicleId': 'veh-9',
          'severity': 'MINOR',
          'type': 'BREAKDOWN',
        });
        expect(execRec.member, #reportVehicleIncident);
        expect(execRec.named[#vehicleId], 'veh-9');
        expect(
          execRec.named[#body],
          isA<AppVehiclesVehicleIdIncidentsRequestBody>(),
        );
        expect(execRec.named[#idempotencyKey], 'KEY-1');
      },
    );

    test(
      'ingestTruckPosition → tracking.ingestTruckPositionFromApp con @shipmentId',
      () async {
        await run('ingestTruckPosition', {
          '@shipmentId': 'sh-7',
          'lat': -16.5,
          'lng': -68.1,
          'reported_at': '2026-10-15T12:00:00.000Z',
        });
        expect(trackRec.member, #ingestTruckPositionFromApp);
        expect(trackRec.named[#shipmentId], 'sh-7');
        expect(trackRec.named[#body], isA<TruckPositionInput>());
        // Nota: por diseño (GPS de alta frecuencia) este handler NO reenvía la
        // Idempotency-Key; no debe esperarse en los argumentos.
        expect(trackRec.named.containsKey(#idempotencyKey), isFalse);
      },
    );

    test(
      'recordVehiclePings → telemetry.recordAppVehiclePings con vehicle/route',
      () async {
        await run('recordVehiclePings', {
          '@vehicleId': 'veh-7',
          '@routeId': 'route-3',
          'lat': -16.5,
          'lng': -68.1,
          'recorded_at': '2026-10-15T12:00:00.000Z',
          'speed_kph': 36.0,
          'heading': 90,
          'fix_id': 'veh-7:2026-10-15T12:00:00.000Z',
        });
        expect(telemetryRec.member, #recordAppVehiclePings);
        final body = telemetryRec.named[#body] as AppTelemetryPingsRequestBody;
        expect(body.vehicleId, 'veh-7');
        expect(body.routeId, 'route-3');
        expect(body.pings, hasLength(1));
        expect(body.pings.single.lat, -16.5);
        expect(body.pings.single.speedKph, 36.0);
        expect(body.pings.single.fixId, 'veh-7:2026-10-15T12:00:00.000Z');
        // Mismo diseño que el GPS por-envío: sin Idempotency-Key (idempotencia
        // por fix_id del ping).
        expect(telemetryRec.named.containsKey(#idempotencyKey), isFalse);
      },
    );
  });
}
