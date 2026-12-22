import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/core/network/dio_client.dart';
import 'package:logistics_app/features/service/data/service_order_data_source.dart';
import 'package:logistics_app/features/service/domain/service_order_status.dart';
import 'package:logistics_app/features/service/domain/service_order_type.dart';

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

ServiceOrderDataSource _ds(Dio dio) {
  final container = ProviderContainer(
    overrides: [dioProvider.overrideWithValue(dio)],
  );
  addTearDown(container.dispose);
  return container.read(serviceOrderDataSourceProvider);
}

void main() {
  test('listOrders parsea las órdenes y pasa los filtros', () async {
    final capturing = _CapturingDio();
    final ds = _ds(
      capturing.build({
        'data': [
          {
            'id': 'so-1',
            'code': 'SRV-1',
            'type': 'install',
            'customer_name': 'Ana',
            'address': 'Calle 1',
            'scheduled_date': '2026-12-22',
            'window': '09:00-12:00',
            'status': 'scheduled',
          },
        ],
      }),
    );

    final orders = await ds.listOrders(
      scheduledDate: '2026-12-22',
      status: ServiceOrderStatus.scheduled,
    );

    expect(orders, hasLength(1));
    expect(orders.single.code, 'SRV-1');
    expect(orders.single.type, ServiceOrderType.install);
    expect(orders.single.status, ServiceOrderStatus.scheduled);
    expect(
      capturing.lastRequest!.queryParameters['scheduled_date'],
      '2026-12-22',
    );
    expect(capturing.lastRequest!.queryParameters['status'], 'scheduled');
  });

  test('listOrders degrada a vacío si el backend no lo expone (404)', () async {
    final ds = _ds(_CapturingDio().fail(404));
    expect(await ds.listOrders(), isEmpty);
  });

  test('listOrders propaga un error real (500) como ApiException', () async {
    final ds = _ds(_CapturingDio().fail(500));
    await expectLater(ds.listOrders(), throwsA(isA<ApiException>()));
  });

  test('getOrder parsea el detalle con checklist', () async {
    final ds = _ds(
      _CapturingDio().build({
        'data': {
          'id': 'so-1',
          'code': 'SRV-1',
          'type': 'repair',
          'customer_name': 'Beto',
          'address': 'Calle 2',
          'scheduled_date': '2026-12-22',
          'window': '14:00-18:00',
          'status': 'on_site',
          'checklist': [
            {'label': 'Equipo encendido', 'passed': true},
            {
              'label': 'Cliente conforme',
              'passed': false,
              'note': 'Falta pieza',
            },
          ],
        },
      }),
    );

    final order = await ds.getOrder('so-1');

    expect(order.type, ServiceOrderType.repair);
    expect(order.canResolve, isTrue);
    expect(order.checklist, hasLength(2));
    expect(order.checklist.last.note, 'Falta pieza');
  });

  test('uploadPhoto sube el archivo y devuelve la URL', () async {
    final dir = Directory.systemTemp.createTempSync('svc_photos');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}${Platform.pathSeparator}p.png')
      ..writeAsBytesSync([1, 2, 3]);
    final capturing = _CapturingDio();
    final ds = _ds(
      capturing.build({
        'data': {'url': 'https://cdn/evidence/p.png'},
      }),
    );

    final url = await ds.uploadPhoto(
      serviceOrderId: 'so-1',
      filePath: file.path,
    );

    expect(url, 'https://cdn/evidence/p.png');
    expect(capturing.lastRequest!.path, '/app/service/orders/so-1/photos');
    expect(capturing.lastRequest!.method, 'POST');
  });
}
