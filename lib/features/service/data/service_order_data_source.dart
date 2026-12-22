import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../domain/service_order.dart';
import '../domain/service_order_status.dart';

/// Lee las órdenes de servicio técnico (OLA 5.1) por **Dio directo**: el
/// contrato todavía no está en el cliente generado. Degrada: si el backend aún
/// no lo expone (404/405) la agenda queda vacía (la tarjeta se oculta por
/// capability). Al regenerar, pasa al cliente y se quita el Dio directo.
class ServiceOrderDataSource {
  const ServiceOrderDataSource(this._ref);

  final Ref _ref;

  Dio get _dio => _ref.read(dioProvider);

  /// Agenda del técnico (sus órdenes). Filtros opcionales por fecha y estado.
  Future<List<ServiceOrder>> listOrders({
    String? scheduledDate,
    ServiceOrderStatus? status,
    int? page,
  }) async {
    final query = <String, Object?>{};
    if (scheduledDate != null) query['scheduled_date'] = scheduledDate;
    if (status != null && status != ServiceOrderStatus.unknown) {
      query['status'] = status.code;
    }
    if (page != null) query['page'] = page;
    try {
      final res = await _dio.get<Map<String, Object?>>(
        '/app/service/orders',
        queryParameters: query,
      );
      final data = res.data?['data'];
      if (data is! List) return const <ServiceOrder>[];
      return [
        for (final order in data)
          if (order is Map)
            ServiceOrder.fromJson(order.cast<String, Object?>()),
      ];
    } on DioException catch (e) {
      final error = ApiException.fromDio(e);
      if (error.status == 404 || error.status == 405) {
        return const <ServiceOrder>[];
      }
      throw error;
    }
  }

  /// Detalle de una orden de servicio.
  Future<ServiceOrder> getOrder(String serviceOrderId) async {
    try {
      final res = await _dio.get<Map<String, Object?>>(
        '/app/service/orders/${Uri.encodeComponent(serviceOrderId)}',
      );
      final data = res.data?['data'];
      if (data is! Map) {
        throw const ApiException(
          status: 0,
          title: 'Respuesta inesperada',
          detail: 'No se pudo leer la orden de servicio.',
        );
      }
      return ServiceOrder.fromJson(data.cast<String, Object?>());
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Sube una foto de evidencia de la orden y devuelve su URL.
  /// `POST /app/service/orders/{id}/photos` multipart (campo `photo`) →
  /// `{data:{url}}`, idempotente. YA está en el spec del backend (existe porque
  /// una orden de servicio puede no tener envío y el uploader de POD exige
  /// `shipment_id`); va por Dio directo solo hasta el próximo regen del cliente.
  Future<String> uploadPhoto({
    required String serviceOrderId,
    required String filePath,
  }) async {
    try {
      final form = FormData.fromMap({
        'photo': await MultipartFile.fromFile(filePath),
      });
      final res = await _dio.post<Map<String, Object?>>(
        '/app/service/orders/${Uri.encodeComponent(serviceOrderId)}/photos',
        data: form,
      );
      final data = res.data?['data'];
      final url = data is Map ? data['url'] : null;
      if (url is! String || url.trim().isEmpty) {
        throw const ApiException(
          status: 0,
          title: 'Respuesta inesperada',
          detail: 'No se pudo subir la foto.',
        );
      }
      return url.trim();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final serviceOrderDataSourceProvider = Provider<ServiceOrderDataSource>(
  ServiceOrderDataSource.new,
);

/// Agenda de órdenes de servicio del técnico (sus órdenes).
final serviceOrdersProvider = FutureProvider.autoDispose<List<ServiceOrder>>(
  (ref) => ref.read(serviceOrderDataSourceProvider).listOrders(),
);

/// Detalle de una orden de servicio por su id.
final serviceOrderProvider = FutureProvider.autoDispose
    .family<ServiceOrder, String>(
      (ref, id) => ref.read(serviceOrderDataSourceProvider).getOrder(id),
    );
