// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accepted_envelope.dart';
import '../models/cancel_reason_request.dart';
import '../models/create_collection_order_request.dart';
import '../models/create_supply_order_request.dart';
import '../models/dispatch_collection_order_request.dart';
import '../models/get_integrations_replenishment_collection_orders_collection_order_id_response.dart';
import '../models/get_integrations_replenishment_collection_orders_response.dart';
import '../models/get_integrations_replenishment_supply_orders_response.dart';
import '../models/get_integrations_replenishment_supply_orders_supply_order_id_response.dart';
import '../models/set_pickups_request.dart';
import '../models/set_supply_lines_request.dart';
import '../models/status11.dart';
import '../models/status12.dart';

part 'replenishment_client.g.dart';

@RestApi()
abstract class ReplenishmentClient {
  factory ReplenishmentClient(Dio dio, {String? baseUrl}) =
      _ReplenishmentClient;

  /// Create a supply order (replenishment CD-to-store)
  @POST('/integrations/replenishment/supply-orders')
  Future<AcceptedEnvelope> createSupplyOrder({
    @Body() required CreateSupplyOrderRequest body,
  });

  /// List supply orders
  @GET('/integrations/replenishment/supply-orders')
  Future<GetIntegrationsReplenishmentSupplyOrdersResponse> listSupplyOrders({
    @Query('status') Status11? status,
    @Query('origin_node_id') String? originNodeId,
  });

  /// Get a supply order
  @GET('/integrations/replenishment/supply-orders/{supplyOrderId}')
  Future<GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse>
  getSupplyOrder({@Path('supplyOrderId') required String supplyOrderId});

  /// Replace supply order lines (draft only)
  @PUT('/integrations/replenishment/supply-orders/{supplyOrderId}/lines')
  Future<AcceptedEnvelope> setSupplyLines({
    @Path('supplyOrderId') required String supplyOrderId,
    @Body() required SetSupplyLinesRequest body,
  });

  /// Approve a supply order (emits replenishment.supply_order_approved)
  @POST('/integrations/replenishment/supply-orders/{supplyOrderId}/approve')
  Future<AcceptedEnvelope> approveSupplyOrder({
    @Path('supplyOrderId') required String supplyOrderId,
  });

  /// Mark a supply order in transit
  @POST(
    '/integrations/replenishment/supply-orders/{supplyOrderId}/mark-in-transit',
  )
  Future<AcceptedEnvelope> markSupplyOrderInTransit({
    @Path('supplyOrderId') required String supplyOrderId,
  });

  /// Mark a supply order received
  @POST(
    '/integrations/replenishment/supply-orders/{supplyOrderId}/mark-received',
  )
  Future<AcceptedEnvelope> markSupplyOrderReceived({
    @Path('supplyOrderId') required String supplyOrderId,
  });

  /// Cancel a supply order
  @POST('/integrations/replenishment/supply-orders/{supplyOrderId}/cancel')
  Future<AcceptedEnvelope> cancelSupplyOrder({
    @Path('supplyOrderId') required String supplyOrderId,
    @Body() required CancelReasonRequest body,
  });

  /// Create a multi-origin collection order
  @POST('/integrations/replenishment/collection-orders')
  Future<AcceptedEnvelope> createCollectionOrder({
    @Body() required CreateCollectionOrderRequest body,
  });

  /// List collection orders
  @GET('/integrations/replenishment/collection-orders')
  Future<GetIntegrationsReplenishmentCollectionOrdersResponse>
  listCollectionOrders({
    @Query('status') Status12? status,
    @Query('consolidation_node_id') String? consolidationNodeId,
  });

  /// Get a collection order
  @GET('/integrations/replenishment/collection-orders/{collectionOrderId}')
  Future<GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse>
  getCollectionOrder({
    @Path('collectionOrderId') required String collectionOrderId,
  });

  /// Replace collection pickups (draft only)
  @PUT(
    '/integrations/replenishment/collection-orders/{collectionOrderId}/pickups',
  )
  Future<AcceptedEnvelope> setPickups({
    @Path('collectionOrderId') required String collectionOrderId,
    @Body() required SetPickupsRequest body,
  });

  /// Dispatch a collection order (emits replenishment.collection_order_dispatched)
  @POST(
    '/integrations/replenishment/collection-orders/{collectionOrderId}/dispatch',
  )
  Future<AcceptedEnvelope> dispatchCollectionOrder({
    @Path('collectionOrderId') required String collectionOrderId,
    @Body() required DispatchCollectionOrderRequest body,
  });

  /// Complete a collection order
  @POST(
    '/integrations/replenishment/collection-orders/{collectionOrderId}/complete',
  )
  Future<AcceptedEnvelope> completeCollectionOrder({
    @Path('collectionOrderId') required String collectionOrderId,
  });

  /// Cancel a collection order
  @POST(
    '/integrations/replenishment/collection-orders/{collectionOrderId}/cancel',
  )
  Future<AcceptedEnvelope> cancelCollectionOrder({
    @Path('collectionOrderId') required String collectionOrderId,
    @Body() required CancelReasonRequest body,
  });
}
