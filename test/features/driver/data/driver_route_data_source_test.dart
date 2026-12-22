import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/core/network/dio_client.dart';
import 'package:logistics_app/features/driver/data/datasources/driver_route_data_source.dart';

import '../support/driver_test_support.dart';

/// Dio que captura la última petición y responde [body]/[status] sin red real.
class _CapturingDio {
  RequestOptions? lastRequest;

  Dio build(Object? body, {int status = 200}) => Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          lastRequest = options;
          handler.resolve(
            Response<Object?>(
              requestOptions: options,
              statusCode: status,
              data: body,
            ),
          );
        },
      ),
    );

  Dio fail(int status) => Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          lastRequest = options;
          handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response<Object?>(
                requestOptions: options,
                statusCode: status,
              ),
            ),
          );
        },
      ),
    );
}

DriverRouteDataSource _dataSource(Dio dio) {
  final container = ProviderContainer(
    overrides: [dioProvider.overrideWithValue(dio)],
  );
  addTearDown(container.dispose);
  return container.read(driverRouteDataSourceProvider);
}

void main() {
  test(
    'reorderRouteStops postea el nuevo orden y parsea la ruta devuelta',
    () async {
      final returned = buildRoute(
        stops: [
          buildStop(id: 's3', shipmentId: 'ship-3', sequence: 1),
          buildStop(id: 's1', shipmentId: 'ship-1', sequence: 2),
        ],
      );
      final capturing = _CapturingDio();
      // Dio serializa el body con jsonEncode en la red real (los enums del
      // contrato se vuelven String vía `toJson`); el doble resuelve sin red, así
      // que round-trip por JSON para que la respuesta sea fiel al cable.
      final ds = _dataSource(
        capturing.build(jsonDecode(jsonEncode({'data': returned.toJson()}))),
      );

      final route = await ds.reorderRouteStops(
        vehicleId: 'v1',
        shipmentIds: const ['ship-3', 'ship-1'],
        occurredAt: DateTime.utc(2026, 12, 22, 15, 30),
      );

      // Pegó al endpoint correcto con el cuerpo esperado.
      expect(capturing.lastRequest!.method, 'POST');
      expect(capturing.lastRequest!.path, '/app/vehicles/v1/route/reorder');
      final body = capturing.lastRequest!.data as Map<String, Object?>;
      expect(body['shipment_ids'], ['ship-3', 'ship-1']);
      expect(body['occurred_at'], '2026-12-22T15:30:00.000Z');

      // Devolvió la ruta reordenada del backend.
      expect(route.stops.map((s) => s.shipmentId).toList(), [
        'ship-3',
        'ship-1',
      ]);
    },
  );

  test('reorderRouteStops mapea un error del backend a ApiException', () async {
    final capturing = _CapturingDio();
    final ds = _dataSource(capturing.fail(422));

    await expectLater(
      ds.reorderRouteStops(
        vehicleId: 'v1',
        shipmentIds: const ['ship-1'],
        occurredAt: DateTime.utc(2026, 12, 22),
      ),
      throwsA(isA<ApiException>()),
    );
  });

  test('reorderRouteStops falla claro si la respuesta no trae data', () async {
    final capturing = _CapturingDio();
    final ds = _dataSource(capturing.build({'nope': true}));

    await expectLater(
      ds.reorderRouteStops(
        vehicleId: 'v1',
        shipmentIds: const ['ship-1'],
        occurredAt: DateTime.utc(2026, 12, 22),
      ),
      throwsA(isA<ApiException>()),
    );
  });
}
