// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/app_warehouse_cycle_count_request_body.dart';
import '../models/app_warehouse_picks_confirm_request_body.dart';
import '../models/app_warehouse_picks_release_request_body.dart';
import '../models/app_warehouse_picks_request_body.dart';
import '../models/app_warehouse_put_away_request_body.dart';
import '../models/format.dart';
import '../models/get_app_warehouse_ai_anomalies_response.dart';
import '../models/get_app_warehouse_ai_congestion_response.dart';
import '../models/get_app_warehouse_ai_narration_response.dart';
import '../models/get_app_warehouse_ai_slotting_response.dart';
import '../models/get_app_warehouse_layout_response.dart';
import '../models/get_app_warehouse_locations_response.dart';
import '../models/get_app_warehouse_resolve_barcode_response.dart';
import '../models/get_app_warehouse_scene_response.dart';
import '../models/mode.dart';
import '../models/post_app_warehouse_cycle_count_response.dart';
import '../models/post_app_warehouse_picks_confirm_response.dart';
import '../models/post_app_warehouse_picks_release_response.dart';
import '../models/post_app_warehouse_picks_response.dart';
import '../models/post_app_warehouse_put_away_response.dart';
import '../models/with_stock.dart';

part 'warehouse_client.g.dart';

@RestApi()
abstract class WarehouseClient {
  factory WarehouseClient(Dio dio, {String? baseUrl}) = _WarehouseClient;

  /// Dónde está un SKU (ubicaciones + ruta legible + coordenadas del bin).
  ///
  /// OLA VI (F11.2). Dado un SKU (y opcionalmente un nodo) devuelve las ubicaciones donde está, con la ruta legible (zona · pasillo · rack · bin) y las coordenadas del bin (x,y,z + dimensiones) para pintar un mini-mapa o resaltar el gemelo 3D. Por defecto solo ubicaciones con stock > 0.
  ///
  /// [withStock] - Por defecto true (solo ubicaciones con stock > 0). with_stock=0/false incluye vacías.
  ///
  /// [page] - 1-based page number for offset pagination (E-02). When present, the response is sliced and a `meta` object is added. Omitting all pagination params returns the full collection unchanged.
  ///
  /// [perPage] - Page size for offset or cursor pagination (max 200).
  ///
  /// [cursor] - Opaque cursor for cursor pagination (E-02), taken from a previous response's `meta.next_cursor`. Preferred over `page` for large, growing collections.
  @GET('/app/warehouse/locations')
  Future<GetAppWarehouseLocationsResponse> appWarehouseLocations({
    @Query('sku') required String sku,
    @Query('page') int? page = 1,
    @Query('per_page') int? perPage = 50,
    @Query('node_id') String? nodeId,
    @Query('with_stock') WithStock? withStock,
    @Query('cursor') String? cursor,
  });

  /// Resolve a scanned product barcode to its SKU (field app)
  @GET('/app/warehouse/resolve-barcode')
  Future<GetAppWarehouseResolveBarcodeResponse> resolveWarehouseBarcode({
    @Query('code') required String code,
  });

  /// Spatial layout of a warehouse node (envelope + bins), optional time-travel.
  ///
  /// [at] - ISO-8601; reconstruye la ocupación a ese instante (time-travel).
  @GET('/app/warehouse/layout')
  Future<GetAppWarehouseLayoutResponse> getWarehouseLayout({
    @Query('node_id') required String nodeId,
    @Query('at') DateTime? at,
  });

  /// 3D twin SCENE of a warehouse node (per-bin position, size and color), tiled and streamable.
  ///
  /// Minimal payload to paint the 3D digital twin of a node: position, size and color per bin, tiled by region (DX-001) and streamable per chunk (DX-003b). Reuses the cached layout. Scope W-058.
  ///
  /// [mode] - Color mode; defaults to occupancy.
  ///
  /// [cell] - Tile cell side in meters; defaults to config.
  ///
  /// [chunkCol] - With chunk_row, returns only that chunk (streaming); otherwise the whole scene.
  ///
  /// [format] - rich (one object per bin, default) or packed (columnar, typed-array friendly).
  @GET('/app/warehouse/scene')
  Future<GetAppWarehouseSceneResponse> getWarehouseScene({
    @Query('node_id') required String nodeId,
    @Query('mode') Mode? mode,
    @Query('cell') num? cell,
    @Query('chunk_col') int? chunkCol,
    @Query('chunk_row') int? chunkRow,
    @Query('format') Format? format,
  });

  /// Auto-slotting plan for a warehouse node (AI-001).
  ///
  /// Deterministic rule-based before/after suggestions to move high-rotation stock toward the picking/dock front. No ML. Scope W-058.
  ///
  /// [limit] - Cap of highest-gain suggestions; defaults to 10.
  @GET('/app/warehouse/ai/slotting')
  Future<GetAppWarehouseAiSlottingResponse> getWarehouseAiSlotting({
    @Query('node_id') required String nodeId,
    @Query('limit') int? limit,
  });

  /// Warehouse anomalies for a node (AI-002).
  ///
  /// Deterministic rule-based anomaly list (most severe first) to highlight each bin and show a plain-language reason. No ML. Scope W-058.
  ///
  /// [zThreshold] - Standard-deviation sensitivity; defaults to 2.0.
  ///
  /// [staleDays] - Days without movement to flag dormant stock; defaults to 180.
  ///
  /// [limit] - List cap; defaults to 50.
  @GET('/app/warehouse/ai/anomalies')
  Future<GetAppWarehouseAiAnomaliesResponse> getWarehouseAiAnomalies({
    @Query('node_id') required String nodeId,
    @Query('z_threshold') num? zThreshold,
    @Query('stale_days') int? staleDays,
    @Query('limit') int? limit,
  });

  /// Aisle and dock congestion simulation for a node (AI-003).
  ///
  /// Deterministic rule-based ESTIMATE (not a forecast; response is flagged estimate=true) to color aisles in the twin/map. No ML. Scope W-058.
  ///
  /// [dockDoors] - Dock doors for the bottleneck; defaults to 2.
  ///
  /// [limit] - Row cap; defaults to 50.
  @GET('/app/warehouse/ai/congestion')
  Future<GetAppWarehouseAiCongestionResponse> getWarehouseAiCongestion({
    @Query('node_id') required String nodeId,
    @Query('dock_doors') int? dockDoors,
    @Query('limit') int? limit,
  });

  /// Guided narrated tour of a warehouse node (AI-004).
  ///
  /// Deterministic ordered stops with camera focus and templated text (template key + params with real numbers). No prose: the client resolves templates via i18n. Scope W-058.
  @GET('/app/warehouse/ai/narration')
  Future<GetAppWarehouseAiNarrationResponse> getWarehouseAiNarration({
    @Query('node_id') required String nodeId,
  });

  /// Export the current 3D twin of a warehouse node as glTF 2.0 (DX-002).
  ///
  /// glTF 2.0 export of the current digital-twin state of one node, for interchange with external 3D tools. Scope W-058.
  ///
  /// [cell] - Tile cell side in meters; defaults to config.
  @GET('/app/warehouse/scene.gltf')
  Future<dynamic> exportWarehouseSceneGltf({
    @Query('node_id') required String nodeId,
    @Query('cell') num? cell,
  });

  /// Put away scanned stock into a destination location (field app)
  @POST('/app/warehouse/put-away')
  Future<PostAppWarehousePutAwayResponse> putAwayScannedStock({
    @Body() required AppWarehousePutAwayRequestBody body,
  });

  /// Record a cycle count; the counter is taken from the token (field app)
  @POST('/app/warehouse/cycle-count')
  Future<PostAppWarehouseCycleCountResponse> recordWarehouseCycleCount({
    @Body() required AppWarehouseCycleCountRequestBody body,
  });

  /// Pick reservation step (reserved) over a location+SKU (field app)
  @POST('/app/warehouse/picks')
  Future<PostAppWarehousePicksResponse> reserveWarehousePick({
    @Body() required AppWarehousePicksRequestBody body,
  });

  /// Pick reservation step (confirmed) over a location+SKU (field app)
  @POST('/app/warehouse/picks/confirm')
  Future<PostAppWarehousePicksConfirmResponse> confirmWarehousePick({
    @Body() required AppWarehousePicksConfirmRequestBody body,
  });

  /// Pick reservation step (released) over a location+SKU (field app)
  @POST('/app/warehouse/picks/release')
  Future<PostAppWarehousePicksReleaseResponse> releaseWarehousePick({
    @Body() required AppWarehousePicksReleaseRequestBody body,
  });
}
