# Roadmap de rediseño completo — logistics-app (dic 2026)

> **Escrito para:** vos (dueño) y quien toque el código después. Es el plan maestro del rediseño
> app-wide que pediste: performance + UX/UI + flujos paso a paso, **todas las vistas y componentes**.
> Sintetiza 5 auditorías en paralelo (performance, UX chofer+picking+bodega, UX tienda+transportista+
> consulta, UX supervisor+planner+admin, componentes/design-system) + los tips del backend en su
> rediseño (`docs/distrack-ease-principles-mobile.md` del repo backend) + las decisiones ya tomadas.
>
> **Estado:** NADA de esto está implementado todavía. Es el roadmap. No se corrió flutter/dart/build.
> Cada ítem lleva **esfuerzo** (S/M/L) y **prioridad** (P0–P3). Al final hay el orden de ejecución por fases.

---

## Principio rector (del backend, adoptado)

La app la usan choferes, gente de tienda y de andén — **personas que no entienden de apps**, con guantes,
bajo el sol, con una mano, en teléfonos de 320 dp y 512 MB–1 GB de RAM. Todo el rediseño se mide contra esto:

- **Primero la tarea, no el dato:** cada pantalla responde "¿qué querés hacer?", no "acá están los campos".
- **Lenguaje llano:** nada de jerga (SKU, UUID, "bulto", "emitir", "autorizar", "fuera de ruta").
- **Divulgación progresiva:** mostrar lo mínimo; lo secundario se expande a pedido.
- **Acciones largas = paso a paso:** un paso = una decisión, progreso visible ("Paso N de M"), "Siguiente"
  siempre tocable, aviso ámbar "Falta: …" cuando falta algo (nunca un botón gris y mudo).
- **Señal en vivo, nunca pantalla rota:** estados vacíos que informan, nunca error mientras carga.
- **Acción costosa/masiva = resumen + confirmar** antes de ejecutar.

---

## SECCIÓN 1 — Consolidación de roles: el chofer absorbe preparador y tripulante (P0)

Decisión del dueño (vía selección): el **preparador/andén** y el **tripulante/ayudante** se eliminan de la
app "por temas de seguridad" y sus funciones las **absorbe el chofer**. Si el backend aún manda uno de esos
roles en el login → **BLOQUEAR el login** (no mapear a chofer).

> ⚠️ **Realidad del backend (confirmada dic-2026):** el backend **NO migra cuentas y SIGUE EMITIENDO**
> `preparador` y `tripulante` como hasta ahora (la absorción es solo-app/UX; el backend no toca el enum Role).
> El dueño, sabiendo esto, **mantiene el bloqueo de login igual**: toda cuenta con preparador/tripulante
> **queda fuera de la app** hasta que el dueño las **migre a chofer a mano en el backend**. Riesgo asumido
> por el dueño. La app es acá la única barrera de UX.
>
> ⚠️ **Hueco de seguridad que NO cierra esta vía:** como el backend mantiene `tripulante` read-only, el gap
> server-side `execution:write` del tripulante **sigue abierto** (la app no debe ser la única barrera). Su
> fix (negar `execution:write` al tripulante server-side) sigue pendiente del OK del dueño en el chat del
> backend, aparte de este roadmap.

### 1.1 Fusionar las tareas de preparación bajo el chofer · M · P0
- En cada `*_routes.dart` de picking, cambiar `roles:{UserRole.picker}` → `roles:{UserRole.driver}`.
- Confirmar que el chofer ya tiene la ability `execution:write` (lo tiene — cubre los escaneos de preparación).
- `usesLabelPrinter` (en `user_role.dart`) hoy = picker/supervisor/admin → **agregar driver** para que el
  chofer vea impresión de etiquetas. **Backend verifica el endpoint de imprimir** al dar el OK.
- `assignVehicle`: hoy endpoint-gated; el chofer tomando la preparación puede necesitar asignar camión →
  confirmar con backend qué abilities cubre.

### 1.2 Retirar el rol tripulante/ayudante · M · P0
- Quitar `UserRole.crewMember` del login y de la navegación. **NO borrar** `my-crew`/`fleet_client`/
  `get_my_crew`/`my_crew.dart`: eso es la **vista de cuadrilla DEL chofer** (ver su camión), no el login del
  ayudante. Solo se retira el *login* como ayudante y sus tareas de solo-lectura.
- El módulo `lib/features/crew/` de login-ayudante queda dormido/retirado; documentar qué se conserva.

### 1.3 Bloqueo de login por rol absorbido · S · P0
- En el parseo de rol del login, si llega `picker`/`preparador`/`crewMember`/`tripulante` → **no crear sesión**,
  mostrar mensaje claro ("Esta cuenta ya no se usa en la app. Hablá con tu supervisor.") y volver al login.
- **El backend seguirá emitiendo esos roles** (no migra): el bloqueo es permanente hasta que el dueño cambie
  la cuenta a chofer a mano en el backend. El chofer-real no se ve afectado; solo se bloquean esos roles.

### 1.4 Reagrupar el Inicio del chofer por momento del día · M · P0
- Hoy el chofer verá tareas de preparación + ruta mezcladas. Reagrupar el home del chofer en bloques por
  momento: **Preparar → Cargar → Salir → Cierre**. Un bloque a la vez, el actual destacado.
- Quitar del selector de broadcasts (`admin_broadcasts_screen.dart:79`) los roles `preparador`/`transportista`
  que ya no aplican tras la absorción.

### 1.5 Limpieza transversal · S · P1
- Grep de `UserRole.picker` / `UserRole.crewMember` (16 ocurrencias en 10 archivos) y ajustar cada una.
- Actualizar tests que asuman esos roles.
- **Pedido al backend** (doc en `docs/backend-requests/`): dejar de emitir picker/crewMember, migrar cuentas
  a chofer, confirmar abilities de impresión y asignación de camión para el chofer.

---

## SECCIÓN 2 — Fundación de design system (habilita todo lo demás)

Los componentes base ya son sólidos (`StatTile`, `StatusPill`, `EmptyState`, `AsyncValueView`, tema con alto
contraste, toques ≥48). Lo que falta son **3 piezas compartidas** que hoy están reinventadas por pantalla y
que son la base del paso-a-paso.

### 2.1 `PrimaryActionFooter` compartido · M · P0 (habilita 3 reglas del dueño)
- Hoy `pod_screen.dart:192` arma a mano Material(elevation 8)+SafeArea+Column con "qué falta" (`missingText`)
  + botón deshabilitado-hasta-completo. Ese patrón se repite en varias pantallas de driver/store, y **otras
  pantallas cortas lo rompen** (login/2FA ponen el botón dentro del `ListView` → scrollea y lo tapa el teclado).
- Crear `PrimaryActionFooter({child/hint, primary, enabled})`: botón fijo al pie (56 dp), aviso ámbar "Falta: …"
  cuando `!enabled`, y que **exponga su altura** (MediaQuery/InheritedWidget) para que el snack lea el
  `bottomClearance` solo (hoy `kBottomActionClearance=96` se pasa a mano y si se olvida el aviso tapa el botón).
- Aplicar a: login, 2FA, POD, fallida, store drop, pickup_pod, formularios admin.

### 2.2 `AppWizard` / stepper reutilizable · L · P0 (base del paso-a-paso)
- No existe stepper genérico. **Ya hay un molde de facto**: `settings/presentation/printer_setup_screen.dart`
  + `printer_setup_step.dart` (enum con number/title/count, `LinearProgressIndicator` step/total,
  `PopScope`+`_back()` que retrocede un paso antes de cerrar, `switch(step)` del cuerpo). Extraerlo a
  `core/widgets/wizard/`.
- API propuesta:
  ```dart
  class WizardStep { String title, subtitle; AppIcon icon; bool Function() isComplete; WidgetBuilder builder; }
  class AppWizard { List<WizardStep> steps; Future<bool> Function() onFinish; WidgetBuilder? summaryBuilder; String? title; }
  class WizardController { next(); back(); goTo(int); } // ValueNotifier<int>
  ```
- Reglas de oro: **una ruta go_router por wizard** (no una ruta por paso → no rompe el stack ni la cola
  offline); `PopScope(canPop: isFirstStep)` → "atrás" del sistema retrocede un paso; `isComplete()` gobierna
  "Siguiente" del `PrimaryActionFooter` con el "qué falta"; progreso "Paso N de M"; cuerpo en `ListView`
  (desplaza con teclado) para entrar en 320 dp; **cada paso encola con su propia Idempotency-Key** (el backend
  ya tiene idempotencia en las rutas de escritura); paso final de resumen (`summaryBuilder`) + `showSubmitOutcome`;
  paso "Listo".
- Validar migrando `printer_setup_screen` al componente nuevo.

### 2.3 Spinner de marca único en botones async · S · P1
- Hoy hay 3 variantes: `login_screen.dart:335` usa `AnimatedAppIcon(syncing, loading)` (marca), pero
  `two_factor_challenge_screen.dart:190` y `notifications_list_screen.dart:235` usan `CircularProgressIndicator`
  gris plano. Crear `BrandButtonSpinner` (o estado `loading` del botón del tema) y usarlo en todos los botones
  async.

### 2.4 Badge de no leídos en pestaña "Avisos" · M · P1
- Existe `inboxUnreadCountProvider` pero la pestaña 3 (Avisos) del nav no muestra punto/contador → el usuario
  no ve que hay avisos sin entrar. Agregar punto rojo/contador en el `_NavItem`.

### 2.5 Unificar anchos y limpiar docs obsoletos · S · P2
- `role_home_screen.dart:79` (900) y `all_tasks_screen.dart:39` (1080) reinventan `sidePadding` en vez de
  `ResponsiveBody`; 4 constantes sueltas (520/720/900/1080). Unificar en `AppBreakpoints` + envolver con `ResponsiveBody`.
- Corregir comentarios engañosos: `app_nav.dart:7-8` describe 4 índices cuando hay 5 (center=2); el comentario
  de `app_snack.dart` sobre "duplicado en fleet_ops_common" ya no aplica.
- `SectionCard` monta `InkWell` aunque `onTap==null` → ripple fantasma; montarlo solo si `onTap!=null` (S·P3).

---

## SECCIÓN 3 — Flujos paso a paso (sobre `AppWizard`)

Convertir las acciones largas/tediosas en wizards de un paso por decisión. Varias pantallas **ya modelan el
patrón correcto** (POD, Fallida, StoreDrop, ResolveFailure tienen footer "qué falta" + pasos lógicos); el
trabajo es formalizarlas sobre el componente compartido.

### 3.1 POD del chofer (primer candidato) · L · P0
- `driver/pod_screen.dart`: hoy una sola pantalla larga. Pasos: **Escanear producto → Foto (obligatoria) →
  Firma → (opcional: documento/COD) → Confirmar**. La sección documento/COD ya quedó colapsada tras
  "Agregar documento o cobro" (hecho en pain-points); en el wizard es un paso opcional.

### 3.2 Pickup POD de tienda · L · P1
- `store/pickup_pod_screen.dart` es **el** candidato a wizard: 5 pasos **Productos → Firma → Foto → Documento →
  Confirmar**. Hoy el orden numerado contradice el flujo real. "Marcar a mano" (ya agregado) vive en el paso Productos.

### 3.3 Entrega fallida · M · P1
- `driver/failed_delivery_screen.dart` / `resolve_failure_screen.dart`: pasos **Motivo → Foto/Nota (condicional
  al motivo) → Confirmar**. `requires_photo` del motivo no bloquea por el archivo (sube async por la cola);
  cumplimiento por señal en el body (`has_photo:true`), como ya se acordó con el backend.

### 3.4 Checklist pre-salida por ruta · M · P1
- Agrupar en pasos por sección en vez de una lista larga. Sin checklist no se entrega (gate ya existe).

### 3.5 Preparación / Carga del chofer · M · P2
- `picking/prepare_order_screen.dart` y la carga: escanear → confirmar por grupos, con resumen.

### 3.6 Mandar camión a mantenimiento (admin) · M · P2
- `send_to_maintenance_sheet.dart`: hoy bottom sheet largo que ejecuta sin confirmar. Pasar a full-screen por
  pasos: **Tipo → Taller/Nota → Quién toma los pendientes → Resumen/confirmar**.

### 3.7 Pasos de "resumen antes de confirmar" (no wizard lineal) · M · P1
- **Armar un viaje** (`trip_builder_screen.dart`): el armado es iterativo (no wizard), pero falta un paso/hoja
  de **resumen antes de guardar**: camión, paradas en orden, recorrido/duración, avisos de ventana, carga kg →
  "Confirmar y guardar".
- **Broadcast** (`admin_broadcasts_screen.dart`): convertir la vista previa en paso "Revisar y enviar" con
  **conteo de destinatarios** + confirmación (hoy envía a decenas/cientos sin confirmar).

---

## SECCIÓN 4 — Performance

La base ya está muy optimizada (tiers de memoria 10/24/40/64 MB, SVG→.vec compilado, Dio sin isolate, polling
gateado por socket/lifecycle/ahorro, imágenes con `ResizeImage`/`cacheWidth` en todos lados, tiles OSM en disco
+ decodificación en isolate, marcador interpolado). Los hallazgos reales son pocos y acotados:

### 4.1 Rebuild del mapa por cada fix GPS · M · P1
- `active_delivery/delivery_map.dart:668`: el `build()` hace `ref.watch(deliveryDriverFixProvider)`, que emite
  en CADA fix (~1 Hz en marcha) → se re-ejecuta todo el build (offRoute, reroute, heading, LayoutBuilder, Stack)
  por segundo durante toda la ruta. Fix: mover el subárbol dependiente del fix a un `Consumer`/`select` chico, o
  calcular offRoute/driver dentro del `ref.listen` (ya existe en :656) y guardar en estado.

### 4.2 Lista de productos no perezosa en preparación · M · P1
- `picking/dispatch_lines_body.dart:88`: `ListView(children:[for grupo... for línea...])` construye TODAS las
  tarjetas de golpe → jank + memoria en pedidos de 100+ líneas. Pasar a `ListView.builder`/`SliverList` con
  índice aplanado.

### 4.3 ListViews eager en crew_shipments · S · P2
- `crew_shipments_screen.dart:133/318/350`: varios `ListView(...)` eager; revisar si esas listas pueden crecer
  y pasarlas a builder. (Baja porque crew se retira en Sección 1, pero `my-crew` del chofer se conserva.)

### 4.4 Solapar `session.restore()` en arranque · S · P2
- `main.dart:102`: `sessionProvider.restore()` corre secuencial después del bloque `.wait`; podría solaparse con
  las lecturas de secure-storage de deviceId/highContrast. Impacto bajo.

---

## SECCIÓN 5 — UX por clúster de rol

### 5.1 Chofer (incluye lo absorbido de picking) · P1
- Botones gris-y-mudos → tocables + ámbar "Falta:": `report_issue_screen.dart:92`, `resolve_failure_screen.dart:70`.
- `assign_lane_dialog.dart:45`: AlertDialog → full-screen (el `autofocus` del teclado ya se apagó en pain-points).
- Ícono+texto en worklist/sku; rojo→ámbar en `fuel_screen`; botón fijo al pie en `stop_detail`.
- "Fuera de ruta" → "Reacomodando ruta…" (hecho); "Llegué" con subtítulo (hecho).

### 5.2 Tienda / transportista / consulta · P2–P3
- Carrier deliver: intro de escaneo en 2 pasos + mostrar **nombre de producto legible y unitId corto** (hoy
  SKU/unitId crudo = fuga de jerga).
- Lookup `OrderStatusCard`: un encabezado de **una frase humana** + detalle en `ExpansionTile`.
- `counter_pickup` scan: el ícono necesita etiqueta de texto.
- Herramientas de oficina del carrier (ocultas): botones gris-y-mudos en `_query()`.

### 5.3 Supervisor / planner / admin · P1–P2
- **Confirmación + resumen en 4 acciones masivas/costosas** (ALTA): "Abrir fechas"
  (`admin_calendar_screen.dart:148`), Broadcast a rol/tienda con conteo (`admin_broadcasts_screen.dart:115`),
  Reprogramar por ciudad (`reschedule_screen.dart:155`), Mandar a mantenimiento (`send_to_maintenance_sheet.dart:65`).
- Botón principal nunca gris-mudo: `trip_builder_screen.dart:302`, `staff_document_form.dart:129`,
  `admin_calendar` `_HourSlotSheet:841` → habilitar + validar con snack, o helper "qué falta".
- Veredicto: el resto de supervisor/admin ya cumple las reglas del dueño; no hace falta rediseño masivo ahí.

---

## SECCIÓN 6 — Accesibilidad / tema

- Verificar (no es bug confirmado): con textScale 1.3 del sistema + `fontSizeFactor 1.1` interno, los títulos
  BarlowCondensed 800 grandes pueden apretar en 320 dp. La mayoría ya usa FittedBox/ellipsis; probar
  `GreetingHeader` y `HeroTaskCard` a 1.3. · S · P2.
- Todo lo demás (contraste alto, modo oscuro, toques ≥48, tipografía) ya conforme.

---

## SECCIÓN 7 — Dependencias del backend (derivar en paralelo)

1. **Absorción de roles:** el dueño decidió que es **solo-app**; el backend NO migra ni deja de emitir
   picker/crewMember. Pendientes reales del backend: (a) confirmar abilities de impresión y asignación de
   camión para el chofer; (b) **cerrar el gap server-side** negando `execution:write` al tripulante (seguridad,
   pendiente del OK del dueño en el chat del backend); (c) opcional: migrar a mano las cuentas preparador/
   tripulante a chofer para que no queden bloqueadas por la app.
2. **Tips ya confirmados por el backend** (incorporados arriba): idempotencia en rutas de escritura (habilita
   wizards por paso), RFC7807 por campo, enums case-insensitive/estables (no hardcodear), paginación opt-in,
   nunca UUID (usar order_reference), productos siempre name+SKU, campos pesados on-demand (route_geometry al
   abrir mapa, fotos por signed-URL, rerouteGeometry Valkey TTL 90s), ETag/304.
3. **Geocoding de paradas / reroute** (gap conocido): la geometría real de calles y el off-route dependen del
   job del backend; la app ya degrada con trazo por paradas.

---

## Orden de ejecución (fases)

**Fase 0 — Fundación (desbloquea todo):** 2.1 `PrimaryActionFooter`, 2.2 `AppWizard`. (M+L)

**Fase 1 — Roles (P0, decisión firme):** 1.1–1.4 consolidación + bloqueo de login + Inicio por momento del día.
En paralelo: derivar al backend la Sección 7.1.

**Fase 2 — Paso a paso núcleo:** 3.1 POD, 3.3 Fallida, 3.4 Checklist, 3.2 Pickup POD; spinner de marca (2.3) y
badge de avisos (2.4).

**Fase 3 — Performance:** 4.1 mapa, 4.2 lista de preparación.

**Fase 4 — UX por clúster:** 5.1 chofer, 5.3 acciones masivas admin (confirmación + resumen), 3.7 resúmenes
(viaje/broadcast).

**Fase 5 — Pulido:** 5.2 tienda/carrier/lookup, 3.5/3.6 wizards secundarios, 2.5 anchos/docs, 6 accesibilidad,
4.3/4.4 perf menor.

**Definición de terminado por fase (lo corre el dueño):** `dart format lib test` → `flutter analyze` →
`flutter test <carpeta>` → `flutter test`, reportando números. Tests nuevos: widget + `testOnScreens` (4 tamaños,
textScale 1.3) para cada pantalla/wizard tocado.
