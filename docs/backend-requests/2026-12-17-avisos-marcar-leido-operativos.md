# Avisos operativos: marcar leído por usuario

**Fecha:** 2026-12-17 · **Origen:** rediseño 2 (Sección E.1, lectura de Avisos) · **Prioridad:** P2

## Qué pasa

La bandeja de Avisos ahora distingue **leído / no leído** y muestra la fecha ("hace 2 h"). Para los
**avisos de empresa** (broadcasts / `StaffInboxItem`) ya funciona: la app llama `markRead(broadcastId)` al
abrirlos y el contador baja.

Para los **avisos operativos** (`NotificationView`, estado de envío) el contrato ya expone
`read_at` (`// When the authenticated user read it; null = unread`), pero **la app no tiene cómo marcarlos
leídos**: el data source operativo solo tiene `listNotifications`, `getNotification/{id}` y
`suppressNotification/{id}`. No hay endpoint de marcar-leído.

Resultado: el punto rojo de "sin leer" de un aviso operativo **no se apaga nunca desde la app**, salvo que
el backend ya lo marque solo.

## Qué necesito (una de las dos)

1. **Confirmar** que `GET /app/notifications/{id}` (el detalle) **marca `read_at` para el usuario
   autenticado** al abrirlo. Si es así, no hace falta nada más: la app refresca la lista por socket/al
   volver y el punto se apaga solo. Solo decímelo para documentarlo.
2. **Si no lo hace**, exponer un marcador explícito, idempotente:
   - `POST /app/notifications/{id}/read` → setea `read_at = now()` para el usuario; repetir no cambia nada.
   - (Opcional) `POST /app/notifications/read-all` para "marcar todo leído".
   - 200 o 204; que `read_at` aparezca poblado en la siguiente lista/detalle.

## Qué hace la app mientras tanto

- Ya renderiza el estado leído/no-leído según `read_at` (contrato actual) y la fecha con `created_at`.
- Si elegís la opción 2, la app llama al endpoint al abrir el detalle (optimista) y refresca
  `inboxUnreadCountProvider`. Lo cableo cuando confirmes el path/método.
- No se bloquea nada: sin el endpoint, el punto sigue el `read_at` que mande el backend.
