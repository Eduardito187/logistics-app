import 'package:dio/dio.dart';

import '../api/export.dart';
import 'offline_queue.dart';

/// Mapa central de acciones offline → llamada real al cliente generado.
///
/// Cada feature encola con `OfflineQueue.submit(kind: ...)` usando una de estas
/// claves y `request.toJson()` como payload. Acá se reconstruye la request y se
/// ejecuta. Centralizar el reintento mantiene a los features desacoplados del
/// transporte.
///
/// Cada handler recibe el cliente generado [LogisticsApi] y un [Dio] directo:
/// casi todos usan el cliente. Los pocos que van por Dio NO es porque falte el
/// endpoint en el cliente generado (ya existen todos tras el regen 2026-12-22),
/// sino porque el método generado no deja pasar lo que la cola necesita: la
/// cabecera `Idempotency-Key` (varios métodos no la exponen y el `fromJson` del
/// DTO descarta el campo `idempotency_key` del body que la cola inyecta en
/// `offline_queue.dart`, así que migrarlos perdería la idempotencia por
/// reintento), un `reason` que es código libre (no el enum del DTO) o el bloque
/// `payment` de COD que el DTO no modela. Cada caso lo explica su handler.
///
/// Claves de path (vehículo, envío) viajan en el payload con prefijo `@`.
const Map<String, OfflineActionHandler> offlineHandlers = {
  // --- Preparador / andén ---
  'recordPreparationScan': _recordPreparationScan,
  // --- Chofer: carga, descarga, entrega ---
  'recordLoadScan': _recordLoadScan,
  'recordUnloadScan': _recordUnloadScan,
  'recordStoreDrop': _recordStoreDrop,
  'recordFailedDelivery': _recordFailedDelivery,
  'recordProofOfDelivery': _recordProofOfDelivery,
  'markStopArrived': _markStopArrived,
  'skipStop': _skipStop,
  'unskipStop': _unskipStop,
  'resolveDeliveryFailure': _resolveDeliveryFailure,
  'carrierHandoff': _carrierHandoff,
  'customerPickupOwnVehicle': _customerPickupOwnVehicle,
  // --- Técnico: órdenes de servicio (OLA 5.1) ---
  'markServiceOnSite': _markServiceOnSite,
  'resolveServiceOrder': _resolveServiceOrder,
  'reportVehicleIncident': _reportVehicleIncident,
  'ingestTruckPosition': _ingestTruckPosition,
  'recordVehiclePings': _recordVehiclePings,
  'reportDeliveryIssue': _reportDeliveryIssue,
  // --- Push ---
  'updateDevicePushToken': _updateDevicePushToken,
  // --- Tienda / nodos ---
  'recordNodeReception': _recordNodeReception,
  'receiveUnitAtNode': _receiveUnitAtNode,
};

Future<void> _recordPreparationScan(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return api.execution.recordPreparationScan(
    body: PreparationScanRequest.fromJson(p),
    idempotencyKey: key,
  );
}

Future<void> _recordLoadScan(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return api.execution.recordLoadScan(
    body: ScanRequest.fromJson(p),
    idempotencyKey: key,
  );
}

Future<void> _recordUnloadScan(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return api.execution.recordUnloadScan(
    body: UnloadScanRequest.fromJson(p),
    idempotencyKey: key,
  );
}

/// El chofer deja el pedido en la tienda. El envío va en el path (`@shipmentId`
/// en el payload); el resto del payload es el body.
Future<void> _recordStoreDrop(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return api.execution.recordStoreDrop(
    shipmentId: shipmentId,
    body: AppDeliveriesShipmentIdStoreDropRequestBody.fromJson({
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    }),
    idempotencyKey: key,
  );
}

/// Entrega fallida. `reason` viaja como **código** (string): puede ser un motivo
/// que creó el admin, fuera del enum generado. Por eso va por **Dio directo** y
/// no por el DTO del cliente (que tipa `reason` como enum y rechazaría un código
/// nuevo). La observación opcional viaja en `note`. Idempotencia por header
/// `Idempotency-Key` y también en el body (`idempotency_key`, que la cola ya
/// agregó al payload). Ver `docs/backend-requests/2026-11-17-motivos-de-no-
/// entrega-configurables-por-admin.md`.
Future<void> _recordFailedDelivery(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return dio.post<Object?>(
    '/app/deliveries/failed',
    data: p,
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Prueba de entrega (POD). Por defecto va por el cliente generado. Si la
/// entrega tiene cobro CONTRA ENTREGA (COD), el payload trae `payment`
/// (`{method, amount_cents, currency}`), campo que el DTO generado NO modela
/// todavía (deriva del spec): en ese caso se manda el payload CRUDO por Dio
/// directo al MISMO endpoint, con la `Idempotency-Key` por cabecera. El camino
/// sin COD queda intacto.
Future<void> _recordProofOfDelivery(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  if (p['payment'] != null) {
    return dio.post<Object?>(
      '/app/deliveries/proof-of-delivery',
      data: p,
      options: Options(headers: {'Idempotency-Key': key}),
    );
  }
  return api.execution.recordProofOfDelivery(
    body: ProofOfDeliveryRequest.fromJson(p),
    idempotencyKey: key,
  );
}

/// Registrar que el cliente retiró el envío en su PROPIO vehículo
/// (`transport_mode: customer_pickup_own_vehicle`). Cuerpo `{proof_kind,
/// proof_reference, captured_by, occurred_at?}`. El endpoint SÍ está en el
/// cliente generado (`shipments.recordCustomerPickup`), pero ese método no
/// expone la cabecera `Idempotency-Key` y el `fromJson` del DTO descarta el
/// campo `idempotency_key` del body → va por Dio para conservar la idempotencia
/// de la cola. El envío va en el path (`@shipmentId`). 409 si el envío no está
/// en ese modo o ya cerró → la cola lo trata como fallo no reintentable.
Future<void> _customerPickupOwnVehicle(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return dio.post<Object?>(
    '/app/shipments/$shipmentId/customer-pickup',
    data: {
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    },
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Reporte de llegada a la parada (geocerca automática o manual "Llegué"). El
/// envío va en el path (`@shipmentId`); el resto del payload es el body de
/// [StopArrivedRequest] (`source`, `occurred_at`, GPS opcional). Primera
/// llegada gana en el backend, así que auto y manual son idempotentes.
Future<void> _markStopArrived(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return api.execution.markStopArrived(
    shipmentId: shipmentId,
    body: StopArrivedRequest.fromJson({
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    }),
    idempotencyKey: key,
  );
}

/// Saltar una parada (seguir con la siguiente y volver después). Cuerpo
/// `{occurred_at, reason?}`. El endpoint SÍ está en el cliente generado
/// (`execution.skipRouteStop`), pero ese método no expone `Idempotency-Key` y el
/// `fromJson` del DTO descarta `idempotency_key` → se mantiene Dio para no perder
/// la idempotencia de la cola. El envío va en el path (`@shipmentId`).
Future<void> _skipStop(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return dio.post<Object?>(
    '/app/deliveries/$shipmentId/skip',
    data: {
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    },
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Retomar una parada saltada. Cuerpo `{occurred_at}`. El endpoint SÍ está en el
/// cliente generado (`execution.unskipRouteStop`), pero ese método no expone
/// `Idempotency-Key` y el `fromJson` del DTO descarta `idempotency_key` → se
/// mantiene Dio para conservar la idempotencia de la cola. El envío va en el path
/// (`@shipmentId`).
Future<void> _unskipStop(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return dio.post<Object?>(
    '/app/deliveries/$shipmentId/unskip',
    data: {
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    },
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Resolver una no-entrega (tras una entrega fallida): reprogramar, reintentar
/// hoy o devolver a depósito. Cuerpo `{resolution, target_date?}` (`target_date`
/// es fecha de calendario `Y-m-d`, requerida al reprogramar). El endpoint SÍ está
/// en el cliente generado (`execution.resolveDeliveryFailure`), pero ese método
/// no expone `Idempotency-Key` y el `fromJson` del DTO descarta `idempotency_key`
/// → se mantiene Dio para conservar la idempotencia de la cola. El envío va en el
/// path (`@shipmentId`).
Future<void> _resolveDeliveryFailure(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return dio.post<Object?>(
    '/app/deliveries/$shipmentId/resolve-failure',
    data: {
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    },
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Marcar al técnico EN SITIO de una orden de servicio (OLA 5.1). Sin cuerpo. El
/// endpoint SÍ está en el cliente generado (`service.markServiceOnSite`), pero
/// ese método no expone `Idempotency-Key` → se mantiene Dio para conservar la
/// idempotencia de la cola. La orden va en el path (`@serviceOrderId`).
Future<void> _markServiceOnSite(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final serviceOrderId = p['@serviceOrderId']! as String;
  return dio.post<Object?>(
    '/app/service/orders/$serviceOrderId/on-site',
    data: {
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    },
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Resolver una orden de servicio con evidencia: cuerpo `{photo_urls, checklist}`
/// (las fotos ya subidas, sus URLs; el checklist completo). El endpoint SÍ está
/// en el cliente generado (`service.resolveServiceOrder`), pero ese método no
/// expone `Idempotency-Key` y el `fromJson` del DTO descarta `idempotency_key` →
/// se mantiene Dio para conservar la idempotencia de la cola. La orden va en el
/// path (`@serviceOrderId`).
Future<void> _resolveServiceOrder(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final serviceOrderId = p['@serviceOrderId']! as String;
  return dio.post<Object?>(
    '/app/service/orders/$serviceOrderId/resolve',
    data: {
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    },
    options: Options(headers: {'Idempotency-Key': key}),
  );
}

/// Entregar al transportista (handoff): cierra la parada como "entregado al
/// transportista", NO como entregado al cliente. Cuerpo `{carrier_hub_node_id,
/// carrier_id?, occurred_at?, lat?, lng?}`. Va por el cliente generado
/// (`execution.recordCarrierHandoff`), que SÍ expone `Idempotency-Key`, así que
/// la idempotencia de la cola se conserva por cabecera (igual que
/// `recordStoreDrop`/`markStopArrived`). El envío va en el path (`@shipmentId`).
Future<void> _carrierHandoff(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return api.execution.recordCarrierHandoff(
    shipmentId: shipmentId,
    body: AppDeliveriesShipmentIdCarrierHandoffRequestBody.fromJson({
      for (final entry in p.entries)
        if (!entry.key.startsWith('@')) entry.key: entry.value,
    }),
    idempotencyKey: key,
  );
}

Future<void> _reportVehicleIncident(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final vehicleId = p['@vehicleId']! as String;
  return api.execution.reportVehicleIncident(
    vehicleId: vehicleId,
    body: AppVehiclesVehicleIdIncidentsRequestBody.fromJson(p),
    idempotencyKey: key,
  );
}

Future<void> _ingestTruckPosition(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return api.tracking.ingestTruckPositionFromApp(
    shipmentId: shipmentId,
    body: TruckPositionInput.fromJson(p),
  );
}

/// Posición GPS del camión por el camino de TELEMETRÍA (lote), que es el único
/// que alimenta el motor de desvío/reruteo del backend (el endpoint por-envío
/// solo deja la miga de pan; `/telemetry/pings` hace fan-out a tracking Y
/// dispara el off-route). El vehículo va en `@vehicleId` (requerido); la ruta y
/// el chofer, opcionales, en `@routeId`/`@driverId`. El resto del payload es el
/// `VehiclePing`. Idempotencia por `fix_id` del ping (no por Idempotency-Key: el
/// endpoint no lo lleva). Se manda un ping por fila (cada fila = un POST de la
/// cola), dentro de un lote de 1.
Future<void> _recordVehiclePings(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final vehicleId = p['@vehicleId']! as String;
  final ping = VehiclePing.fromJson({
    for (final entry in p.entries)
      if (!entry.key.startsWith('@')) entry.key: entry.value,
  });
  return api.telemetry.recordAppVehiclePings(
    body: AppTelemetryPingsRequestBody(
      vehicleId: vehicleId,
      routeId: p['@routeId'] as String?,
      driverId: p['@driverId'] as String?,
      pings: [ping],
    ),
  );
}

/// Inconveniente de la entrega que NO la cierra (demora, acceso…). El envío va
/// en el path: se guarda como `@shipmentId` en el payload.
Future<void> _reportDeliveryIssue(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  final shipmentId = p['@shipmentId']! as String;
  return api.execution.reportDeliveryIssue(
    shipmentId: shipmentId,
    body: DeliveryIssueRequest.fromJson(p),
    idempotencyKey: key,
  );
}

/// Identificador push (FID de FCM) del dispositivo actual; `null` = baja.
/// PUT idempotente por naturaleza: no lleva clave.
Future<void> _updateDevicePushToken(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return api.auth.updateDevicePushToken(
    body: AppDevicesCurrentPushTokenRequestBody.fromJson(p),
  );
}

Future<void> _recordNodeReception(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return api.execution.recordNodeReception(
    body: NodeReceptionRequest.fromJson(p),
    idempotencyKey: key,
  );
}

Future<void> _receiveUnitAtNode(
  LogisticsApi api,
  Dio dio,
  String key,
  Map<String, Object?> p,
) {
  return api.execution.receiveUnitAtNode(
    body: ReceiveUnitAtNodeRequest.fromJson(p),
    idempotencyKey: key,
  );
}
