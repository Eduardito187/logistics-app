// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/app_shipments_shipment_cod_request_body.dart';
import '../models/app_shipments_shipment_customer_pickup_request_body.dart';
import '../models/app_shipments_shipment_service_level_request_body.dart';
import '../models/delivery_mode.dart';
import '../models/get_app_business_accounts_account_balance_response.dart';
import '../models/get_app_kpis_daily_response.dart';
import '../models/get_app_shipments_low_confidence_addresses_response.dart';
import '../models/get_app_shipments_response.dart';
import '../models/get_app_shipments_shipment_balance_response.dart';
import '../models/get_app_shipments_shipment_legs_response.dart';
import '../models/get_app_shipments_shipment_response.dart';
import '../models/get_app_shipments_summary_response.dart';
import '../models/order_lookup_response.dart';
import '../models/order_source.dart';
import '../models/post_app_shipments_reschedule_preview_response.dart';
import '../models/post_app_shipments_reschedule_response.dart';
import '../models/post_app_shipments_shipment_customer_pickup_response.dart';
import '../models/post_app_shipments_shipment_geocode_response.dart';
import '../models/post_integrations_shipments_import_response.dart';
import '../models/put_app_shipments_shipment_cod_response.dart';
import '../models/put_app_shipments_shipment_service_level_response.dart';
import '../models/receive_shipment_accepted.dart';
import '../models/receive_shipment_request.dart';
import '../models/reschedule_shipments_request.dart';
import '../models/shipment_status.dart';

part 'shipments_client.g.dart';

@RestApi()
abstract class ShipmentsClient {
  factory ShipmentsClient(Dio dio, {String? baseUrl}) = _ShipmentsClient;

  /// Close shipment by customer pickup with own vehicle (OLA 4.2)
  @POST('/app/shipments/{shipment}/customer-pickup')
  Future<PostAppShipmentsShipmentCustomerPickupResponse> recordCustomerPickup({
    @Path('shipment') required String shipment,
    @Body() required AppShipmentsShipmentCustomerPickupRequestBody body,
  });

  /// Delivered vs pending balance by SKU (OLA 4.5)
  @GET('/app/shipments/{shipment}/balance')
  Future<GetAppShipmentsShipmentBalanceResponse> getShipmentBalance({
    @Path('shipment') required String shipment,
  });

  /// Consolidated backorder balance for a B2B account (OLA 4.5)
  @GET('/app/business-accounts/{account}/balance')
  Future<GetAppBusinessAccountsAccountBalanceResponse>
  getBusinessAccountBalance({@Path('account') required String account});

  /// Aggregated shipment board summary (SQL aggregates, cached ~45 s).
  ///
  /// [destinationNodeId] - Forced to the own node for the Store role.
  @GET('/app/shipments/summary')
  Future<GetAppShipmentsSummaryResponse> getShipmentSummary({
    @Query('date') DateTime? date,
    @Query('date_from') DateTime? dateFrom,
    @Query('date_to') DateTime? dateTo,
    @Query('destination_node_id') String? destinationNodeId,
    @Query('delivery_mode') DeliveryMode? deliveryMode,
  });

  /// Operational KPIs of one day, scoped server-side by role (driver / fleet / node).
  ///
  /// [date] - Defaults to today (America/La_Paz).
  ///
  /// [nodeId] - Supervisor/admin only.
  ///
  /// [vehicleId] - Supervisor/admin only.
  ///
  /// [driverId] - Supervisor/admin only (fleet driver id).
  @GET('/app/kpis/daily')
  Future<GetAppKpisDailyResponse> getDailyKpis({
    @Query('date') DateTime? date,
    @Query('node_id') String? nodeId,
    @Query('vehicle_id') String? vehicleId,
    @Query('driver_id') String? driverId,
  });

  /// Open read-only order lookup by order code or label id (any app role).
  ///
  /// Read-only lookup available to every authenticated app role, with NO role scope: a store finds orders of another store and a picker finds orders of another city. `q` is resolved in this order: exact order code (external id or order reference, case-insensitive), then a scanned label id, then a partial text match (3+ characters). The partial match always covers the order code and order reference; it also covers the customer NAME and DOCUMENT only for admin, supervisor and store roles. For any other role a text that only matches customer data returns 404 (never 403). Returns up to 10 shipments; an order split into several shipments returns all of them, with the same payload for every role. `can_process` tells whether the caller could operate each shipment (false = view only).
  ///
  /// [q] - Order code, order reference or scanned label id. Admin, supervisor and store roles may also search by customer name or document.
  @GET('/app/orders/lookup')
  Future<OrderLookupResponse> lookupOrders({@Query('q') required String q});

  /// List received orders, optionally filtered by status and source.
  ///
  /// Supports optional offset or cursor pagination (E-02). Without any pagination parameter the full collection is returned unchanged; with `page`/`per_page` or `cursor` the response is sliced and a `meta` object is added. Cursor pagination is preferred for this growing collection and uses keyset (seek by shipment `id`, a time-ordered UUID v7): `next_cursor` is an opaque token, so a deep page costs the same as the first one instead of scanning and discarding rows.
  ///
  /// [status] - One or more statuses, case-insensitive, sent comma-separated (status=planned,received). The server also accepts the repeated `status[]=` form. Unknown values return 422.
  ///
  /// [include] - Comma-separated extras. `count_by_status` adds meta.count_by_status (same filters except status).
  ///
  /// [q] - Búsqueda en el servidor por código de pedido (external_id / order_reference), nombre o documento del cliente. Sin distinguir mayúsculas; coincide por contenido. Se combina con los demás filtros.
  ///
  /// [city] - Ciudad. Si el valor es un código de departamento (la_paz, santa_cruz, cochabamba, oruro, potosi, chuquisaca, tarija, beni, pando; exacto, en minúsculas) filtra por el departamento de DESTINO del envío (`destination_department`). Cualquier otro texto coincide, sin distinguir mayúsculas, con la ciudad del envío o, si no la tiene resuelta, con su dirección. Aplica también a `meta.count_by_status`.
  ///
  /// [vehicleId] - Solo envíos asignados a ese vehículo (entrega abierta o parada en una ruta suya).
  ///
  /// [deliveryDate] - Atajo de un solo día; equivale a delivery_date_from = delivery_date_to.
  ///
  /// [readyForPickup] - true = solo pedidos cuya recepción en su tienda destino ya se concilió y que todavía no se entregaron (el cliente puede pasar a retirarlos). Para la bandeja de recojo usarlo junto con delivery_mode=store_pickup. Accepts true/false/1/0.
  ///
  /// [pendingPreparation] - true = deja solo los pedidos asignados en planificación (PLANNED / IN_EXECUTION) que TODAVÍA NO tienen una entrega de ejecución abierta: los pendientes de preparar / de asignación de vehículo (incluye los que solo tienen etiquetas emitidas). Al asignarles un vehículo se abre la entrega (= preparado) y SALEN de esta lista. false o ausente = sin filtro. Se combina en AND con los demás filtros y con el alcance por rol, e implica status ∈ {PLANNED, IN_EXECUTION}: no combinar con status=received (daría vacío). La paginación (total, cursor y has_more / next_page) respeta este filtro; solo meta.count_by_status lo ignora (los contadores por estado se calculan sobre el universo sin el filtro de estado). Accepts true/false/1/0.
  ///
  /// [deliveryDateFrom] - Promised delivery date lower bound (inclusive). Shipments without a date are excluded.
  ///
  /// [deliveryDateTo] - Promised delivery date upper bound (inclusive); must be on or after delivery_date_from.
  ///
  /// [destinationNodeId] - Filtra por nodo destino. Para el rol Tienda se fuerza server-side a su nodo asignado e ignora este parámetro, de modo que una tienda solo ve sus propios envíos.
  ///
  /// [page] - 1-based page number for offset pagination (E-02). When present, the response is sliced and a `meta` object is added. Omitting all pagination params returns the full collection unchanged.
  ///
  /// [perPage] - Page size for offset or cursor pagination (max 200).
  ///
  /// [cursor] - Opaque cursor for cursor pagination (E-02), taken from a previous response's `meta.next_cursor`. Preferred over `page` for large, growing collections.
  @GET('/app/shipments')
  Future<GetAppShipmentsResponse> listShipments({
    @Query('page') int? page = 1,
    @Query('per_page') int? perPage = 50,
    @Query('status') List<ShipmentStatus>? status,
    @Query('delivery_mode') DeliveryMode? deliveryMode,
    @Query('include') String? include,
    @Query('q') String? q,
    @Query('city') String? city,
    @Query('vehicle_id') String? vehicleId,
    @Query('delivery_date') DateTime? deliveryDate,
    @Query('ready_for_pickup') bool? readyForPickup,
    @Query('pending_preparation') bool? pendingPreparation,
    @Query('source') OrderSource? source,
    @Query('delivery_date_from') DateTime? deliveryDateFrom,
    @Query('delivery_date_to') DateTime? deliveryDateTo,
    @Query('destination_node_id') String? destinationNodeId,
    @Query('cursor') String? cursor,
  });

  /// List orders whose delivery address has low confidence.
  ///
  /// Supports optional offset or cursor pagination (E-02); see listShipments. Without pagination parameters the full collection is returned unchanged.
  ///
  /// [page] - 1-based page number for offset pagination (E-02). When present, the response is sliced and a `meta` object is added. Omitting all pagination params returns the full collection unchanged.
  ///
  /// [perPage] - Page size for offset or cursor pagination (max 200).
  ///
  /// [cursor] - Opaque cursor for cursor pagination (E-02), taken from a previous response's `meta.next_cursor`. Preferred over `page` for large, growing collections.
  @GET('/app/shipments/low-confidence-addresses')
  Future<GetAppShipmentsLowConfidenceAddressesResponse>
  listLowConfidenceAddresses({
    @Query('cursor') String? cursor,
    @Query('page') int? page = 1,
    @Query('per_page') int? perPage = 50,
  });

  /// Get a received order by id
  @GET('/app/shipments/{shipment}')
  Future<GetAppShipmentsShipmentResponse> getShipment({
    @Path('shipment') required String shipment,
  });

  /// Re-geocode (recalculate the confidence of) an order's delivery address
  @POST('/app/shipments/{shipment}/geocode')
  Future<PostAppShipmentsShipmentGeocodeResponse> geocodeShipmentAddress({
    @Path('shipment') required String shipment,
  });

  /// Receive an order into the platform (idempotent by source + external reference).
  ///
  /// Único punto de ingreso de pedidos desde fuentes externas. Es idempotente por la pareja (source, external_id): reenviar el mismo pedido no crea un envío nuevo y responde 202.
  @POST('/integrations/shipments')
  Future<ReceiveShipmentAccepted> receiveShipment({
    @Body() required ReceiveShipmentRequest body,
  });

  /// Bulk-load orders from a CSV/Excel spreadsheet (idempotent per row).
  ///
  /// Carga masiva de pedidos desde una planilla (plantilla F0-SRC-03, CSV UTF-8). Cada fila se ingresa por la API única de recepción, idempotente por (source, external_id). Devuelve un reporte fila por fila (importados, duplicados, fallidos con su motivo); una fila mala no tumba a las demás, por eso responde 200 aunque haya filas fallidas.
  ///
  /// [file] - Spreadsheet file (CSV), up to 10 MB.
  @MultiPart()
  @POST('/integrations/shipments/import')
  Future<PostIntegrationsShipmentsImportResponse> importShipments({
    @Part(name: 'file') required File file,
  });

  /// Shipment multi-leg itinerary with control points.
  ///
  /// Itinerario multi-tramo del envío (hub-and-spoke): cada tramo en orden con su punto de control (not_started / in_transit / arrived / delivered), nombres resueltos de nodo y transportadora (nunca UUID) y timestamps. Sub-recurso de la ficha de operación: mismo alcance por rol que GET /app/shipments/{shipment} (404 si no existe; 403 con su code si está fuera del alcance).
  @GET('/app/shipments/{shipment}/legs')
  Future<GetAppShipmentsShipmentLegsResponse> listShipmentItinerary({
    @Path('shipment') required String shipment,
  });

  /// Set the cash-on-delivery amount of a shipment
  @PUT('/app/shipments/{shipment}/cod')
  Future<PutAppShipmentsShipmentCodResponse> setShipmentCod({
    @Path('shipment') required String shipment,
    @Body() required AppShipmentsShipmentCodRequestBody body,
  });

  /// Set the service level (and optional SLA) of a shipment
  @PUT('/app/shipments/{shipment}/service-level')
  Future<PutAppShipmentsShipmentServiceLevelResponse> setShipmentServiceLevel({
    @Path('shipment') required String shipment,
    @Body() required AppShipmentsShipmentServiceLevelRequestBody body,
  });

  /// Preview a (bulk) reschedule without changing anything.
  ///
  /// Admin, supervisor y planificador. Mismo body y mismas reglas de alcance que POST /app/shipments/reschedule (el supervisor solo tiene esta vista previa). El planificador solo puede previsualizar pedidos puntuales (`scope.shipment_ids`) de su ciudad.
  @POST('/app/shipments/reschedule/preview')
  Future<PostAppShipmentsReschedulePreviewResponse> previewRescheduleShipments({
    @Body() required RescheduleShipmentsRequest body,
  });

  /// Reschedule orders — one, several, a whole truck or a whole city.
  ///
  /// Admin: cualquier alcance. Planificador: SOLO pedidos puntuales (`scope.shipment_ids`, uno o una lista) dentro de su alcance por ciudad; el alcance masivo (`scope.vehicle_id` o `scope.city`) es solo de admin. Los pedidos cerrados (entregados, fallidos, anulados) se omiten y se informan en `skipped`. Una fecha bloqueada en el calendario se rechaza (code date_blocked). Un fallo en un pedido no corta el resto (queda en `failed`). Tope de 500 pedidos por operación (code scope_too_large). Queda auditado.
  @POST('/app/shipments/reschedule')
  Future<PostAppShipmentsRescheduleResponse> rescheduleShipments({
    @Body() required RescheduleShipmentsRequest body,
  });
}
