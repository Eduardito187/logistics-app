# Puesta al día de la app contra el contrato backend (20‑nov → 09‑dic‑2026)

**Fecha:** 2026‑12‑09 · **Fuente:** `C:\Users\ehhuallata\Documents\APP\logistics\docs\flutter-integration-2026-11-20.md`
(contrato de API, verdad de runtime del backend). Sesión app: `logistics-app-5c`.

La app se puso al día con el contrato. Este documento resume **qué cambió en la app** (para que el
backend sepa qué recibe ahora) y **qué falta del lado backend** (dos acciones concretas + una pregunta
de producto). Nada de lo de la app fue probado en teléfono todavía; verificado solo con análisis estático.

---

## A. Hecho en la app (sin esperar al backend)

Todo esto ya está implementado y es compatible con el backend actual.

1. **`X-App-Platform` en cada request `/app/*`** (`AppVersionInterceptor`). Valor `android|ios|web`
   derivado de `defaultTargetPlatform`. Permite que el backend varíe la versión mínima por plataforma y
   alimenta el `Vary: X-App-Platform` de `app-config`. (Contrato §0.2.)

2. **Ya NO se manda ninguna cabecera de device.** Se eliminó `X-Device-Id` del interceptor de auth: el
   contrato §0.2 dice que el binding de dispositivo va por el **cuerpo** (`device.*`) en login/verify y
   después dentro del token Sanctum. (El `device_id` sigue vivo en memoria solo para Crashlytics.)

3. **El muro de actualización (426) lee el cuerpo RFC 7807.** Antes solo miraba el header
   `X-Min-App-Version` y el status 426; ahora, en un 426, también lee del cuerpo `min_app_version` y
   **`update_url`**, y el botón "Actualizar" apunta a ese `update_url` (cae a `APP_UPDATE_URL` de
   compilación si no viene). (Contrato §0.4 / flujo 426.)

4. **Consumo de `GET /app/app-config`** (`lib/core/remote_config/`). Se pide al arrancar (público,
   offline‑first: la app ya corre con defaults y los reemplaza cuando llega). Se consumen:
   - `map.tile_url` → capa de tiles del mapa (`OsmTileLayer`), con respaldo a `MAP_TILES_URL` de build.
   - `polling.notifications_seconds` → cadencia del sondeo de avisos sin leer (antes fijo 45 s).
   - `field.geofence_radius_m` → **expuesto** en `arrivalRadiusMetersProvider` (ver pregunta en C).
   - `version.*`, `feature_flags`, resto de `polling.*` → expuestos para uso futuro.

5. **Corredores de transportista por el catálogo real** (`GET /app/carriers/corridors`). Se dejó de
   derivarlos de las liquidaciones; ahora se usa el endpoint (con etiquetas `from_label`/`to_label` y
   `vehicle_classes[]`), con respaldo a la derivación por liquidaciones si el endpoint falla.

6. **Asignación de vehículo por el cliente generado.** `POST /app/orders/{orderNumber}/vehicle` dejó de
   usar Dio crudo y usa `ExecutionClient.assignOrderVehicle` (ya estaba en el cliente generado).

7. **`staff.message` (mensajería por hilos, §9.2/§10.2): NO se implementa.** Decisión firme del dueño:
   "sin chat en ningún flujo". El canal `inbox.updated` (avisos) sí se consume; la mensajería de hilos no.

---

## B. Falta del lado backend — DOS acciones concretas

### B.1 Regenerar el cliente de la app (acción del DUEÑO) — alto impacto, bajo esfuerzo

El `openapi/v1.yaml` **que tiene la copia de la app está atrasado** respecto del backend. Varios campos
que el contrato promete ya ESTÁN en el `openapi/v1.yaml` del backend pero NO en la copia de la app, así
que **regenerar el cliente los trae sin tocar el backend**. Verificado comparando ambos specs:

| Campo (contrato) | En openapi backend | En openapi app | Lo trae el regen |
|---|---|---|---|
| `PlannedStopView.service_level` | sí | no | ✅ |
| `PlannedStopView.priority` | sí | no | ✅ |
| `PlanView.execution_status` | sí | parcial | ✅ |
| `DeliveryView.failure_resolution` | sí | no | ✅ |
| `DeliveryView.failure_resolved_by` | sí | no | ✅ |
| `DeliveryView.failure_resolution_target_date` | sí | no | ✅ |

Comando: `scripts/regen_api_client.ps1` (lo corre el dueño; ojo con el renumerado de tipos anónimos
`DataN`). Tras regenerar, la app puede cablear filtros/UI que hoy no tienen el campo tipado.

### B.2 Agregar al `openapi/v1.yaml` del backend (acción del BACKEND)

Estos campos existen en runtime (los lista el contrato) pero **faltan en el `openapi/v1.yaml` del
backend** (verificado: 0 coincidencias en ambos specs). Mientras no estén en el spec, ni el regen los
trae:

- **`RouteStopView` / `DriverRouteStop`:** `stop_type` (`delivery|pickup`), `pickup_node_id`,
  `consolidation_node_id`. (Hoy la app ya tiene `arrival_source`, `settled_at`, `pod_*`, pero no estos
  tres; sin ellos la app no puede distinguir una parada de recojo/consolidación de una de entrega por el
  shape tipado.)
- **`AppConfigField.signature_required`:** el contrato §0.1 lista `field:{geofence_radius_m,
  signature_required}` pero el schema `AppConfigField` solo tiene `geofence_radius_m`. Agregarlo para
  poder hacer la firma del POD configurable por servidor.

---

## C. Pregunta de producto (para el dueño / backend)

**¿La app debe reportar la LLEGADA a la parada (`POST /app/deliveries/{id}/arrived`, `source=geofence`)?**

Hoy la app **no** llama a ese endpoint: solo muestra el cartel "Llegaste a destino" como pista visual
cuando el camión entra en la geocerca (radio fijo de 60 m). El contrato §7 tiene
`deliveries/{id}/arrived` (source `geofence|manual`, "primera llegada gana", devuelve `RouteStopView` con
`arrived_at`/`arrival_source`), y `app-config` ahora entrega `field.geofence_radius_m` (ya expuesto en la
app, listo para usar). Falta decidir:

- ¿Se auto‑reporta la llegada al entrar en la geocerca (con el radio server‑driven)? Implica cuidar
  falsos positivos de GPS urbano y batería.
- ¿O solo manual (un botón "Llegué")? ¿O no se reporta y el backend la infiere de la telemetría?

Según la decisión se cablea el `arrivalRadiusMetersProvider` (ya listo) al disparador real. No se
implementó nada especulativo.

---

## D. Flujos nuevos implementados (9‑dic, el dueño aprobó todos)

Construidos en la app (3 agentes, carpetas disjuntas; análisis estático limpio):

- **Chofer:** reportar llegada AUTO por geocerca (radio server‑driven) **+** botón "Llegué" (manual);
  saltar/retomar parada; resolver no‑entrega (reprogramar/reintentar hoy/devolver a depósito); entregar a
  transportista (carrier‑handoff); cobro COD en el POD. Todo offline‑first (cola de outbox).
- **Oficina/supervisor/admin:** fijar monto COD, cambiar nivel de servicio, reprogramar envíos
  (preview+aplicar), tablero de KPIs del día + resumen. Entradas desde la ficha del envío del admin.
- **Herramientas:** buscador de ubicación por SKU en bodega (preparador), pantalla de impresoras de la sede.

### D.1 Gaps NUEVOS encontrados al implementar (verificado app vs backend spec)

**El regen del cliente (dueño) ADEMÁS trae** (ya están en el openapi del backend, faltan en la copia de la app):
`PUT /app/shipments/{shipment}/service-level`; `reschedule.preset`/`shift_id`/`municipality_id` (hoy la
pantalla de reprogramar no ofrece presets por eso); `cod_amount_cents` en `ShipmentView`.

**Ya en el openapi del backend, la app los usa por Dio directo hasta el regen** (el backend `logistics-70`
los agregó el 9‑dic; verificado: 1 coincidencia cada uno en el spec del backend, 0 en la copia de la app):
- `GET /app/warehouse/locations` (buscador por SKU).
- `PUT /app/shipments/{shipment}/cod`.
- `POST /app/deliveries/{shipmentId}/resolve-failure` y `POST /app/deliveries/{shipmentId}/carrier-handoff`.

→ Con el regen, **todo** lo que hoy va por Dio directo o sin tipar pasa al cliente generado; no queda nada
runtime‑only pendiente de spec.

### D.2 Pedidos de producto que surgieron

1. **Monto COD para el POD del chofer:** ningún modelo que ve el chofer (`DriverRouteStop`/`DeliveryView`)
   trae el monto COD adeudado, así que el cobro en el POD quedó **opt‑in** (el chofer activa y tipea el
   monto). Para que sea automático, exponer el `cod_amount_cents`/`cod_currency` en la parada/entrega del chofer.
2. **Elegir el hub del transportista (carrier‑handoff):** ✅ **resuelto.** El backend agregó
   `GET /app/deliveries/{shipmentId}/carrier-hubs` y la app ya lo consume (vía Dio directo, `carrierHubsProvider`):
   el chofer **elige el hub de un selector** (nombre · código · ciudad) y el `carrier_id` se autocompleta desde
   el hub; sin hubs o sin red cae al ingreso manual/escaneo. Pasa al cliente generado con el próximo regen.

## Estado

- A: **hecho** (análisis estático limpio; falta `flutter analyze`/`test` del dueño y prueba en teléfono).
- B.1 (regen): **espera al dueño** — ahora trae todo (A + servicio/preset/cod + los 4 que el backend agregó).
- B.2 (campos en openapi): el backend `logistics-70` **ya agregó** stop_type/pickup_node_id/consolidation_node_id
  (DriverRouteStop) + signature_required (AppConfigField) **y** los 4 paths de D.1. El spec quedó completo;
  solo falta que el dueño regenere el cliente de la app.
- C (reportar llegada): **resuelto** — el dueño eligió AUTO por geocerca **+** manual (ya implementado).
- D: **hecho** en la app. D.1 ya en el spec (regen pendiente). D.2: el endpoint de **hubs** de carrier‑handoff
  ya está consumido (selector en la app, Dio directo). El **COD en la parada del chofer** ya está en el spec
  del backend (`cod_amount_cents`/`cod_currency`); queda **autocompletar el POD con el regen** (hoy opt‑in).

## Auditoría campo‑por‑campo (backend, 9‑dic — autorizada por el dueño)

El backend corrió el diff **spec vs código que arma el payload** (ReadModels `toArray()` + controllers) sobre
los modelos que la app consume. Resultado: **2 drifts reales**, ambos enums a los que les faltaba un valor que
el código YA emite; el backend los agregó al `openapi/v1.yaml` (additivo):

1. `DriverRouteStopStatus`: faltaba **`SKIPPED`** → ahora `[PENDING, COMPLETED, FAILED, RESCHEDULED, SKIPPED]`.
2. `DeliveryStatus`: faltaba **`PARTIALLY_DELIVERED`** → ahora `[PENDING, PREPARED, LOADED, IN_TRANSIT, PARTIALLY_DELIVERED, DELIVERED, FAILED]`.

**Sin drift** (confirmado campo por campo): DriverRouteStop (resto), DriverRoute, Delivery (incl.
`cod_amount_cents`/`cod_currency` y evidence), Plan, PlannedStop, CarrierCorridor, CarrierHandoffHub,
ShipmentSummary, DailyKpis, AppConfig/AppConfigField (incl. `signature_required`). Tipos, nullabilidad, naming
snake_case y presencia: alineados. (Informativo: `WarehouseLayoutView`/`BinCellView` no tienen schema pero NO
son payload de API — alimentan la página Filament 3D; el `GET /app/warehouse/locations` usa `WarehouseSkuLocation`,
que SÍ está documentado y es el que consume la app.)

**Efecto en la app:**
- Pre‑regen ambos valores deserializan a `$unknown` (sin crash) y todos los `switch` tienen default `_`
  (no rompen compilación). Ya se dio **caso propio a `RESCHEDULED`** (existía en el enum sin etiqueta):
  "Reprogramada", tono warning, ícono reloj, en `driver_route_status.dart`.
- **Post‑regen (del dueño), tareas puntuales ya identificadas:**
  - `SKIPPED` → agregar caso en `lib/features/driver/presentation/driver_route_status.dart`
    (`stopColor`/`stopStatusLabel`/`stopTone`/`stopAppIcon`): "Omitida"/"Saltada", tono neutral‑warning.
  - `PARTIALLY_DELIVERED` → agregar caso en los dos `switch` de `DeliveryStatus`
    (`lib/features/driver/presentation/widgets/delivery_state_card.dart` y `load_scan_screen.dart`):
    "Entregada en parte", tono warning.
  - Autocompletar monto COD en el POD con `cod_amount_cents`/`cod_currency` (hoy opt‑in).
