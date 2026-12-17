# Exigencia de cierre del lado backend

- **De:** app interna (logistics-app) — por pedido directo del dueño
- **Para:** backend (`logistics`)
- **Fecha:** 2026-12-14
- **Prioridad:** 🔴 Alta — el dueño pide **cerrar el lado backend al 100%**

La app ya hizo su parte en cada uno de estos puntos (detallado abajo y en los docs citados). Lo que
falta es **tuyo**. Varias cosas están "entregadas en working tree **sin deploy**": eso **no cuenta como
cerrado** — el teléfono pega contra **staging**, y staging no tiene lo último. **Commiteá, migrá y
desplegá a staging** lo que ya está hecho, y terminá lo que sigue abierto. Pedido por punto, en orden.

---

> **Actualización 2026-12-16 (verificación de la sesión del backend, a nivel CÓDIGO):** los **5 ítems P0
> de comportamiento + el spec quedaron RESUELTOS en código** (archivo:línea verificados). Correcciones de
> nombres: el schema de la parada del chofer es `DriverRouteStop` (no "RouteStopView") y ya trae `stop_type`/
> `pickup_node_id`/`consolidation_node_id`; `AppConfigField.signature_required` también está. El scope de
> liquidaciones es `carrier_settlements` (distinto del package `settlement`, que es de sellers). **Lo único
> que sigue pendiente es OPERATIVO y es del dueño:** (a) correr los reconcile de los 384 arrastrados
> (`logistics:tracking:reconcile-from-execution` + `shipments:sync-status`), y (b) deploy a staging + señal
> "SPEC ESTABLE" para el regen del cliente. NO dar por backfilleado ni desplegado hasta que el dueño lo
> confirme. El detalle P0 abajo queda como referencia histórica.

## P0 — Bloqueantes de operación (de la auditoría 2026-11-12) — ✅ resueltos en código, pendientes operativos del dueño

Ref: [`2026-11-12-auditoria-completa-app-pedidos-priorizados.md`](2026-11-12-auditoria-completa-app-pedidos-priorizados.md),
[`2026-11-13-tracking-entrega-conteo-reruteo.md`](2026-11-13-tracking-entrega-conteo-reruteo.md),
[`2026-11-13-etiqueta-entregada-unit-id-reasignacion.md`](2026-11-13-etiqueta-entregada-unit-id-reasignacion.md).

1. **`Shipment.status` nunca avanza** → la worklist arrastra 384 pedidos (incluidos los de octubre).
   `VisibleStatus::allowedNext` no permite `Loaded→Delivered` y la proyección descarta
   `ShipmentDelivered` en silencio. **Criterio:** tras un POD, el envío pasa a `DELIVERED` y sale de la
   worklist; probado en staging con un envío real.
2. **`completed_stops` cuenta fallidas/reprogramadas** como completadas y la ruta se marca `completed`
   sin entregar todo. **Criterio:** una ruta con una parada fallida NO queda `completed`; el conteo de la
   app ya es item-por-item, pero el estado de ruta lo fija el backend.
3. **POD no marca la etiqueta "Entregada"** (el `unit_id` del scan es el `label_id` ULID, no el
   `shipment_units.id` UUID → nunca matchea). **Criterio:** backend resuelve `label_id → unit`; tras el
   POD la etiqueta queda "Entregada". Incluye el UPSERT de `tracking_shipments` para que el reconcile lo
   recupere.
4. **Fuga financiera:** el transportista ve y opera **liquidaciones ajenas**. **Criterio:** scope por
   transportista server-side; un transportista solo ve/opera lo suyo.
5. **POD de tienda con foto falsa:** llega `photo_path:"pendiente"`. **Criterio:** se exige evidencia real
   (o se acepta la señal `has_photo:true` + archivo idempotente por la cola, patrón ya acordado en motivos
   de no-entrega), nunca el string "pendiente".

## P1 — Lo que destraba al teléfono ya mismo (deploy de working-tree)

6. **Desplegar a staging** todo lo "entregado sin deploy" que la app ya consume con respaldo:
   filtros de planes (`GET /app/plans` con `status`/`q`/`date_from/to` + `execution_status`), sockets
   (`/app/broadcasting/config` + eventos `notifications.updated`/`fleet.position`/`planning.run.updated`/
   `plans.updated`), checklist por ruta (`route_id` + `migrate` de la columna), `store-drop` + `delivery_mode`,
   motivos de no-entrega configurables (`logistics-e8`). **Criterio:** todo eso responde en staging; la app
   pasa del respaldo al camino real.
7. **Spec estable + señal para UN regen coordinado.** El openapi que tiene la app está atrasado. Antes del
   deploy, avisá **"SPEC ESTABLE"** con el resumen de todo lo acumulado para regenerar el cliente **una sola
   vez**. Agregá al `openapi/v1.yaml` lo que existe en runtime pero falta en el spec:
   `RouteStopView.stop_type`/`pickup_node_id`/`consolidation_node_id` y `AppConfigField.signature_required`.
   Ref: [`2026-12-09-puesta-al-dia-contrato-nov20-dic09.md`](2026-12-09-puesta-al-dia-contrato-nov20-dic09.md).

## P2 — Features del dueño pendientes de backend

8. **Ruta/reruteo real** (ref: [`2026-11-16-ruta-del-viaje-y-fuera-de-ruta-no-se-generan.md`](2026-11-16-ruta-del-viaje-y-fuera-de-ruta-no-se-generan.md)).
   Tras el fix de GPS (la app ya manda `recordVehiclePings` a `/app/telemetry/pings`), el re-test del 17-nov
   **seguía sin emitir** off_route/reroute. Falta: (a) calcular y persistir la geometría al publicar +
   **geocodificar las paradas**; (b) el motor de ETA en vivo produciendo estado (job `RefreshVehicleEtas`
   corriendo con posiciones); (c) seeder con camión y paradas en la **misma ciudad**. **Criterio:** una ruta
   en staging devuelve `route_geometry` por calles y, ante un desvío, `off_route`/`reroute_geometry`.
9. **Rol tripulante** (ref: [`2026-11-16-rol-tripulante-login-y-alcance.md`](2026-11-16-rol-tripulante-login-y-alcance.md)).
   La app está hecha y **dormida** esperando el rol. Falta: (a) `Role::Tripulante` con abilities solo-lectura
   + seed + asignable en admin; (b) `my-crew` resuelto por **ayudante** (no solo chofer); (c) confirmar que el
   ayudante pasa el GET `vehicles/{id}/route` en solo lectura; (d) `my-crew?date=` para programados; (e)
   usuario `tripulante@dismac.test`. **Criterio:** un tripulante se loguea y ve avisos/perfil + envíos del
   camión; nada más.
10. **Sockets desplegados** (ref: [`2026-11-15-tiempo-real-en-lugar-de-refresco-por-tiempo.md`](2026-11-15-tiempo-real-en-lugar-de-refresco-por-tiempo.md)).
    Ya está en working tree; el dueño quiere tiempo real, no polling. **Criterio:** `/app/broadcasting/config`
    responde en staging y los eventos llegan; la app ya los consume y cae a polling solo de respaldo.

## P3 — Datos e infra

11. **Poblar `destination_node_id`** en el ingest/SAP (la lista de tienda sale vacía sin eso).
12. **Impresoras por nodo** (ref: [`2026-11-11-registro-impresoras-por-nodo.md`](2026-11-11-registro-impresoras-por-nodo.md)):
    `GET /app/printers` (host, puerto, lenguaje).
13. **`image_url` de SKU de colchones** (COL-QUEEN-ORT, BAS-QUEEN) desde el catálogo/SAP.
14. **Robustez sin reinicios manuales** (ref: [`2026-11-12-robustez-backend-sin-reinicios-manuales.md`](2026-11-12-robustez-backend-sin-reinicios-manuales.md)):
    migraciones sin downtime, health gating en deploy, `DB_EMULATE_PREPARES` correcto por PgBouncer.

---

## Lo que la app ya tiene listo esperando esto

- **Fase 1 del roadmap dic-14 (403 de alcance `out_of_scope_*`): HECHA.** `ApiException.isOutOfScope` +
  degradación central en `AsyncValueView` (sin "Reintentar", no desloguea); GPS no reintenta en loop
  (la cola trata 403 como permanente). Solo falta tu deploy del backend con el scope activo para la QA cruzada.
- Planes/filtros, sockets, checklist por ruta, store-drop, motivos de no-entrega, rol tripulante: **cableados
  con respaldo**, listos para pasar al camino real apenas despliegues.

## Criterio de aceptación global

Cada punto **en staging** (no "working tree"), verificado con un caso real, y el `openapi/v1.yaml`
actualizado. Avisá **"SPEC ESTABLE"** para el regen único del cliente.
