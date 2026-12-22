// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/app_service_orders_service_order_id_resolve_request_body.dart';
import '../models/get_app_service_orders_response.dart';
import '../models/get_app_service_orders_service_order_id_response.dart';
import '../models/post_app_service_orders_service_order_id_photos_response.dart';
import '../models/status2.dart';

part 'service_client.g.dart';

@RestApi()
abstract class ServiceClient {
  factory ServiceClient(Dio dio, {String? baseUrl}) = _ServiceClient;

  /// Technician service-order agenda (own orders)
  @GET('/app/service/orders')
  Future<GetAppServiceOrdersResponse> listServiceOrders({
    @Query('scheduled_date') DateTime? scheduledDate,
    @Query('status') Status2? status,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
  });

  /// Get a service order
  @GET('/app/service/orders/{serviceOrderId}')
  Future<GetAppServiceOrdersServiceOrderIdResponse> getServiceOrder({
    @Path('serviceOrderId') required String serviceOrderId,
  });

  /// Mark technician on site
  @POST('/app/service/orders/{serviceOrderId}/on-site')
  Future<void> markServiceOnSite({
    @Path('serviceOrderId') required String serviceOrderId,
  });

  /// Resolve a service order with evidence
  @POST('/app/service/orders/{serviceOrderId}/resolve')
  Future<void> resolveServiceOrder({
    @Path('serviceOrderId') required String serviceOrderId,
    @Body() required AppServiceOrdersServiceOrderIdResolveRequestBody body,
  });

  /// Upload a service order evidence photo and get its reference.
  ///
  /// Sube una foto de evidencia de la orden de servicio y devuelve su referencia (`data.url`), que luego viaja en `resolve.photo_urls`. Existe porque una orden de servicio puede no tener envío, y el uploader de prueba de entrega (`POST /app/deliveries/photos`) exige `shipment_id`. Idempotente por `Idempotency-Key` (header) o `idempotency_key` (campo): la misma clave devuelve la referencia original sin duplicar la foto.
  ///
  /// [idempotencyKey] - Same key returns the original stored reference (201); the photo is never stored twice.
  ///
  /// [photo] - Image only; max 10 MB.
  @MultiPart()
  @POST('/app/service/orders/{serviceOrderId}/photos')
  Future<PostAppServiceOrdersServiceOrderIdPhotosResponse>
  uploadServiceOrderPhoto({
    @Path('serviceOrderId') required String serviceOrderId,
    @Part(name: 'photo') required File photo,
    @Header('Idempotency-Key') String? idempotencyKey,
  });
}
