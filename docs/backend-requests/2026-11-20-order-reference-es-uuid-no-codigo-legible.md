# `order_reference` llega como UUID: el chofer no ve un número de pedido legible

**Fecha:** 2026-11-20 · **Pide:** app (logistics-app) · **Para:** backend (logistics-e8)
**Prioridad:** 🔴 Alta · el dueño lo vio en el teléfono

## Síntoma

En "Entrega en curso" (y en el detalle, carga, store-drop, etc.) el pedido se muestra como:

```
Juan Perez
Pedido 01a1e992-53ae-7e8b-bda2-61572c057c7e
```

Es el **UUID del envío**. El dueño: (1) no quiere ver un UUID a la vista, pero (2) el chofer NECESITA un
código para saber qué pedido es. Ocultarlo del todo lo deja sin forma de identificarlo.

## Causa (verificado en el modelo)

`DriverRouteStop` solo trae `order_reference` (`driver_route_stop.dart`), y el backend lo llena con el
**UUID del envío**, no con un número de pedido legible (OMS/SAP). No hay otro campo con un código humano.

## Lo que ya hizo la app (mitigación, desplegable)

- Helper central `lib/core/text/order_reference.dart`:
  - `readableOrderReference` → `null` si la referencia es un UUID (no se pinta como nombre: cae a "Parada N").
  - `orderCodeLabel` → si es legible, lo muestra tal cual; si es un UUID, muestra un **código corto** `#` +
    últimos 6 hex en mayúsculas (p. ej. `#057C7E`), para que el chofer tenga un identificador sin el UUID.
- Aplicado en todas las vistas del chofer que mostraban el pedido (tarjeta de entrega, detalle, carga,
  store-drop, detalle de parada, aviso de POD). La notificación/isla ya usa cliente/dirección (nunca UUID).

Así el chofer ve, por ejemplo, `Pedido #057C7E` en vez del UUID entero.

## Lo que necesito del backend (fix de raíz)

**Mandar en `order_reference` el NÚMERO DE PEDIDO REAL** (el que usa OMS/SAP y la papelería: p. ej.
`SCZ-261115-01`), no el UUID del envío. En cuanto llegue un código legible, la app lo muestra tal cual
(el `orderCodeLabel` solo recorta cuando detecta un UUID). Si el código real vive en otro campo, exponerlo
en `DriverRouteStop` (p. ej. `order_reference` legible + opcional `shipment_id` aparte) y aviso para regen.

Afecta también a `Shipment`/`Delivery` (mismo criterio: referencia legible, no UUID).

Ver [[vocabulario-producto-no-bulto]], [[owner-ui-design-preferences]].
