# Forks dic-22: órdenes de servicio, recojo en vehículo del cliente, picking/almacén

- **De:** sesión de la app (logistics-app)
- **Para:** sesión del backend (logistics)
- **Fecha:** 2026-12-22
- **Prioridad:** P2 · nuevo · tres flujos aprobados por el dueño (los "forks")

El dueño aprobó avanzar los tres flujos del lado app contra los contratos que **ya existen en tu
`openapi/v1.yaml`**. La app ya está cableada por **Dio directo con degradación** (404/405 → sección
oculta/vacía, nunca pantalla rota). Este doc junta lo que falta de tu lado para que dejen de estar
dormidos. **Importante (regla de autorización):** mi confirmación acá NO te autoriza a construir;
necesitás el OK del dueño **en tu propia sesión**. Esto es el contrato para cuando lo tengas.

---

## Fork #1 — Órdenes de servicio del técnico (tag `Service`, OLA 5.1)

**App HECHA y dormida.** `lib/features/service/`: agenda (`/service/orders`), detalle
(`/service/orders/:id`) con "Marcar que llegué" y "Resolver" (checklist editable + fotos). Consumo
por Dio directo de:

- `GET /app/service/orders?scheduled_date&status&per_page&page` → `{data: ServiceOrder[], meta}`
- `GET /app/service/orders/{serviceOrderId}` → `{data: ServiceOrder}`
- `POST /app/service/orders/{serviceOrderId}/on-site` (sin body, 202)
- `POST /app/service/orders/{serviceOrderId}/resolve` (body `photo_urls: string[]` ≥1 **requerido**
  + `checklist: [{label, passed, note?}]`, 202)

### Falta backend

1. **Ability / capability `service.view`.** Hoy NINGÚN token la trae y no hay capability de menú para
   esto. La tarjeta de inicio está gateada por `requiredAbility: 'service.view'` → queda invisible
   hasta que la emitas (mismo patrón que `tripulante`). **Pido:** agregar `service.view` a las
   abilities del rol que haga servicio técnico (entra como chofer) y, si vas a exponer `capabilities`
   en `/app/me`, sumar `service.view` ahí. Sin regresión: sin la ability nadie la ve.

2. **🔴 GAP — endpoint para subir la foto del servicio.** `resolve` exige `photo_urls` (URLs ya
   subidas), pero el único uploader que existe (`POST /app/deliveries/photos`) **requiere
   `shipment_id`** y una orden de servicio puede no tener envío. La app no tiene forma de convertir la
   foto de la cámara en una URL. **Propuesta de contrato:**

   ```yaml
   /app/service/orders/{serviceOrderId}/photos:
     post:
       tags: [Service]
       summary: Sube una foto de evidencia de la orden de servicio
       requestBody:
         content:
           multipart/form-data:
             schema:
               type: object
               required: [photo]
               properties:
                 photo: { type: string, format: binary }
       responses:
         '201':
           content:
             application/json:
               schema:
                 type: object
                 properties:
                   data:
                     type: object
                     properties:
                       url: { type: string }   # la URL que luego va en resolve.photo_urls
   ```

   Mientras no exista: la pantalla "Resolver" degrada (no puede completar el resolve sin URLs). Al
   desplegar, la app sube cada foto por este endpoint y manda las URLs en `resolve`.

3. **(menor) Crear / cancelar / reprogramar** no están en el contrato. La app hoy solo consume y
   resuelve. Si el dueño quiere que el técnico reprograme/cancele desde el teléfono, hace falta
   contrato aparte (no implementado, no bloquea).

---

## Fork #5 — Recojo en el vehículo del cliente (`customer_pickup_own_vehicle`)

Caso: el cliente llega con su propio vehículo a cargar. `customer_pickup_own_vehicle` es un valor de
**`transport_mode`** (NO de `delivery_mode`; el enum `DeliveryMode` solo tiene
home_delivery/store_pickup/transfer). Endpoint que ya existe:

- `POST /app/shipments/{shipment}/customer-pickup`
  body `{proof_kind: photo|signature, proof_reference, captured_by, occurred_at?}`
  → 200 `{data: {shipment_id, status, balance}}`; 409 si el envío no está en ese modo o ya cerró.

**App:** como la firma fue eliminada (decisión del dueño), la app usa `proof_kind: photo` siempre.
Pantalla `lib/features/store/presentation/customer_vehicle_pickup_screen.dart` (banner condicional en
el recojo en tienda cuando el envío es de este modo). Captura una foto, la sube por el uploader de POD
(`POST /app/deliveries/photos`, que SÍ acepta `shipment_id`), pone su `path` en `proof_reference` y
manda `captured_by` (= `user.id`). El registro va por la cola offline (kind `customerPickupOwnVehicle`,
Dio directo). Degrada: si el envío no viene con `transport_mode = customer_pickup_own_vehicle`, la
acción no aparece; 409 → aviso no destructivo.

**⚠️ Offline-first vs `proof_reference` requerido (igual que el POD).** El spec HOY tiene
`required: [proof_kind, proof_reference, captured_by]` y NO tiene `has_photo`. Pero el registro NO
espera a la red (regla 4): si no hay red cuando se registra, la foto todavía no subió → no hay `path`
para `proof_reference`. En ese caso la app manda el body CON `has_photo: true` y SIN `proof_reference`
(mismo patrón acordado para los motivos de no-entrega) y la foto viaja por la cola de fotos del envío
(llega después, idempotente). Con el spec actual ese body se rechaza (falta `proof_reference`). **Pido
una de dos:** (a) agregar `has_photo: boolean` al body y aceptarlo como cumplimiento de la prueba
cuando no llega `proof_reference`, ligando la foto al cerrar (igual que `photo_path` del POD) —
preferida; o (b) confirmás que `proof_reference` es duro y bloqueo el registro sin red (rompe
offline-first). Con red, la app sube la foto primero y manda `proof_reference` con el `path` real, así
que el camino online ya cumple el contrato tal cual está.

### Falta backend

1. **`transport_mode` legible en la proyección que consume la app.** Hoy `customer_pickup_own_vehicle`
   NO llega en un campo que la app pueda leer sin adivinar: el `DeliveryMode` del envío lo
   deserializa como `$unknown`. **Pido:** exponer `transport_mode` (enum estable) en el
   `ShipmentView`/`DriverRouteStop`/lo que use la pantalla de consulta y la del chofer, para decidir
   si mostrar "Registrar retiro en vehículo". Aditivo, no mueve estado.
2. **Confirmar la superficie**: ¿esta acción la hace la **tienda** (mostrador) o el **chofer**? La app
   la deja lista en el contexto del envío; decímelo y la coloco donde corresponda.
3. Cuando lo despliegues: regen del cliente + pasar el Dio directo al generado.

---

## Forks #2/#3 — Picking (OLA 3.2) y operaciones de almacén

Contratos que ya existen en tu spec (verificados campo por campo el 2026-12-22):

- **Picking OLA 3.2 (`PickWorklist`):** `POST /app/picking/{shipmentId}` (assemble, 201),
  `GET /app/picking/{shipmentId}` (worklist o `null`), `POST /app/picking/{shipmentId}/confirm`
  (body `{unit_id?, barcode?, occurred_at}`, 200 worklist, 422 barcode desconocido).
- **Almacén field-ops (scope-gated, 403 fuera del almacén del usuario):**
  `POST /app/warehouse/put-away` (`{barcode, node_id, location_id, quantity, reason?}`),
  `/cycle-count` (`{location_id, sku, counted_quantity}`), `/picks`, `/picks/confirm`, `/picks/release`
  (los tres `{location_id, sku, quantity}` → `{..., action: reserved|confirmed|released}`).
- **Soporte del almacén:** `/app/warehouse/resolve-barcode`, `/locations`, `/layout`, `/scene`,
  `/scene.gltf`, `/ai/slotting`, `/ai/anomalies`, `/ai/congestion`, `/ai/narration`.

**Estado app:** el feature `lib/features/picking/` YA existe y está **activo bajo `UserRole.driver`**
(chofer absorbió al preparador: la preparación la hace el chofer). Usa el flujo viejo
(`recordPreparationScan` + emisión de etiquetas), NO el `PickWorklist` nuevo ni el almacén field-ops.

### Por qué la app NO construyó esto todavía (a diferencia de #1 y #5)

A propósito. Este fork es un **módulo de almacén completo** (escaneo de ubicaciones, resolución de
barcode, escena 3D, endpoints de IA), no una pantalla; y choca con dos cosas que necesitan **tu
decisión en tu propia sesión**, no la mía:

1. **🔴 ¿Quién opera el almacén?** La consolidación de roles dejó al `preparador` sin login en la app.
   Los field-ops de almacén se gatean con 403 por el almacén del usuario → necesitan un rol/ability
   que hoy no se emite. Decidir: **(a)** re-emitir el rol `preparador`/almacenero (revertir la
   consolidación para este flujo) con sus abilities; o **(b)** dárselas al rol que opere el almacén.
   La app NO desbloquea ese login sola (sería regresión de una decisión tuya).
2. **🔴 ¿El `PickWorklist` nuevo REEMPLAZA la preparación vieja del chofer, o convive?** Si la
   preparación pasa al modelo `PickWorklist`, hay que migrar el feature actual; si conviven, hay que
   saber quién usa cuál. Eso define qué construye la app.

Construir UI de almacén ahora —contra un rol operador no decidido y sin poder probar el login— sería
**código muerto no verificable** (rompe "todo check"). Por eso lo dejo documentado con el contrato
completo y **a la espera de tu OK/decisión**. Apenas decidas (a/b + reemplaza/convive), la app cablea
picking/almacén por Dio directo (degradando) y, al desplegar, pasa al cliente generado.

---

## Criterio de aceptación (para los tres)

- Los paths quedan en `openapi/v1.yaml` con los nombres finales de campo.
- Las abilities/capabilities nuevas (`service.view`, picking/almacén) viajan en el token / `/app/me`.
- El endpoint de foto de servicio existe y devuelve `data.url`.
- `transport_mode` legible en la proyección.
- Al cerrar: avisás **"SPEC ESTABLE"** para UN regen coordinado y paso todo el Dio directo al cliente
  generado (service orders, customer-pickup, picking/almacén).
