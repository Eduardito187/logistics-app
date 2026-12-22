// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/available_to_promise_envelope.dart';
import '../models/fulfillment_mode.dart';
import '../models/get_integrations_inventory_logical_on_hand_response.dart';
import '../models/get_integrations_inventory_lots_for_picking_response.dart';
import '../models/get_integrations_inventory_velocity_response.dart';
import '../models/lot_collection.dart';
import '../models/stock_on_hand_collection.dart';
import '../models/strategy2.dart';

part 'inventory_client.g.dart';

@RestApi()
abstract class InventoryClient {
  factory InventoryClient(Dio dio, {String? baseUrl}) = _InventoryClient;

  /// Stock on-hand by owner.
  ///
  /// Stock on-hand de un almacén/sku agregado por dueño (propio de Dismac vs. consignación de cada seller).
  @GET('/integrations/inventory/on-hand')
  Future<StockOnHandCollection> getStockOnHand({
    @Query('warehouse_id') required String warehouseId,
    @Query('sku') required String sku,
    @Query('owner_party_id') String? ownerPartyId,
    @Query('fulfillment_mode') FulfillmentMode? fulfillmentMode,
  });

  /// Available-to-Promise for a warehouse/sku.
  ///
  /// Stock disponible, no reservado, que el motor de promesa puede comprometer para un almacén/sku,.
  /// opcionalmente por dueño.
  @GET('/integrations/inventory/available-to-promise')
  Future<AvailableToPromiseEnvelope> getAvailableToPromise({
    @Query('warehouse_id') required String warehouseId,
    @Query('sku') required String sku,
    @Query('owner_party_id') String? ownerPartyId,
  });

  /// List stock lots.
  ///
  /// [page] - 1-based page number for offset pagination (E-02). When present, the response is sliced and a `meta` object is added. Omitting all pagination params returns the full collection unchanged.
  ///
  /// [perPage] - Page size for offset or cursor pagination (max 200).
  ///
  /// [cursor] - Opaque cursor for cursor pagination (E-02), taken from a previous response's `meta.next_cursor`. Preferred over `page` for large, growing collections.
  @GET('/integrations/inventory/lots')
  Future<LotCollection> listLots({
    @Query('page') int? page = 1,
    @Query('per_page') int? perPage = 50,
    @Query('warehouse_id') String? warehouseId,
    @Query('sku') String? sku,
    @Query('owner_party_id') String? ownerPartyId,
    @Query('fulfillment_mode') FulfillmentMode? fulfillmentMode,
    @Query('cursor') String? cursor,
  });

  /// List stock lots ordered for picking (FEFO/FIFO)
  @GET('/integrations/inventory/lots-for-picking')
  Future<GetIntegrationsInventoryLotsForPickingResponse> listLotsForPicking({
    @Query('warehouse_id') required String warehouseId,
    @Query('sku') required String sku,
    @Query('owner_party_id') String? ownerPartyId,
    @Query('strategy') Strategy2? strategy = Strategy2.fefo,
  });

  /// SKU outflow velocity and derived ABC classification
  @GET('/integrations/inventory/velocity')
  Future<GetIntegrationsInventoryVelocityResponse> getSkuVelocity({
    @Query('from') DateTime? from,
    @Query('to') DateTime? to,
    @Query('warehouse_id') String? warehouseId,
  });

  /// Logical on-hand by SKU for a warehouse (physical-to-logical reconciliation).
  ///
  /// [afterSku] - Keyset cursor; last SKU of the previous page. Omit for the first page.
  ///
  /// [limit] - Page size (1..1000).
  @GET('/integrations/inventory/logical-on-hand')
  Future<GetIntegrationsInventoryLogicalOnHandResponse>
  getInventoryLogicalOnHand({
    @Query('warehouse_id') required String warehouseId,
    @Query('limit') int? limit = 1000,
    @Query('after_sku') String? afterSku,
  });
}
