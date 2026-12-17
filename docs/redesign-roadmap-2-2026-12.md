# Roadmap de rediseño 2 — logistics-app (dic 2026)

> **Escrito para:** vos (dueño) y quien toque el código después.
>
> **Contexto:** el [roadmap 1](redesign-roadmap-2026-12.md) está cerrado — Fases 0–4 completas (consolidación
> de roles, fundación de design system: `PrimaryActionFooter`/`AppWizard`/`BrandButtonSpinner`, flujos paso a
> paso, performance del mapa/listas, UX por clúster, acciones masivas con resumen) y Fase 5 con lo de alto
> valor hecho. Ese roadmap arregló **lo que estaba roto o confuso**.
>
> **Este roadmap 2 es distinto:** no hay bugs de UX gruesos pendientes. Es el **salto de calidad**: que la app
> se sienta de una sola pieza, con movimiento con intención, que se explique sola, y que lo diferido del
> roadmap 1 se cierre con método. Mismo principio rector del roadmap 1 (gente que no entiende de apps, con
> guantes, bajo el sol o de noche, una mano, 320 dp, 512 MB–1 GB).
>
> **Estado:** NADA de esto está implementado. No se corrió flutter/dart/build. Cada ítem lleva **esfuerzo**
> (S/M/L) y **prioridad** (P0–P3). Al final, orden de ejecución por fases.

---

## Hallazgos que fundan este roadmap (verificados en código, dic-2026)

- **No hay lenguaje de movimiento.** `lib/core/router/app_router.dart` usa solo `builder:` (0
  `pageBuilder`/`CustomTransitionPage`): todas las transiciones son las de plataforma por defecto. El sistema
  `AnimatedAppIcon` (marca) existe pero la navegación entre pantallas es plana. No hay continuidad visual entre
  la tarjeta del inicio que tocás y la pantalla que se abre.
- **El modo oscuro está activo "a ciegas".** `lib/app.dart:117-119` cablea `darkTheme: AppTheme.dark()` con
  `themeMode: ThemeMode.system`. O sea: **si el teléfono del chofer está en oscuro (o de noche en auto), la app
  se ve en un tema que nunca se auditó** para mapa, firma, foto de POD, colores de estado y legibilidad al sol.
  Es un riesgo silencioso, no una mejora.
- **Lo diferido del roadmap 1 sigue abierto:** accesibilidad textScale 1.3 en `GreetingHeader`/`HeroTaskCard`
  (§6 roadmap 1) y solape de `session.restore()` en el arranque (§4.4 roadmap 1).
- **~70 pantallas** (`lib/features/**/presentation/*_screen.dart`), construidas por oleadas distintas →
  consistencia de estados (vacío/carga/error), encabezados y microcopy es desigual aunque los componentes base
  sean sólidos.

---

## SECCIÓN A — Lenguaje de movimiento de marca (P1)

Hoy la app funciona pero se siente "de sistema", no DisTrack. El movimiento con intención es lo que hace que
gente que no entiende de apps **entienda qué pasó** (de dónde salió esta pantalla, qué cambió, que su acción
surtió efecto) sin leer.

### A.1 Transiciones de página con intención · M · P1
- Crear helpers en `core/router/` (p. ej. `brandPage()` que devuelve `CustomTransitionPage`): empuje
  horizontal suave para "entrar en una tarea", fade-through para cambiar de pestaña, y transición desde abajo
  (modal) para hojas/confirmaciones. Reemplazar los `builder:` del router por `pageBuilder:` con el helper.
- Respetar `MediaQuery.disableAnimations`/ahorro de energía y el tier de RAM (en `isVeryLowEnd`, transición
  mínima o fade corto — nada de parallax).

### A.2 Continuidad inicio → tarea (hero) · M · P2
- La tarjeta del inicio (`HeroTaskCard`/`RoleTask`) que tocás debería **crecer hacia** la pantalla que abre
  (Hero compartido por `appIcon` + color de acento), para que el ojo siga el hilo. Candidatos: tarjeta de
  "Entrega en curso", "Preparar", "Consultar pedido".
- Cae a transición normal si el destino no declara el Hero (degradación, nunca pantalla rota).

### A.3 Microinteracciones de resultado unificadas · S · P1
- Ya existe `AnimatedAppIcon` con estados `loading/success/error`. Falta una **convención única** de "tu acción
  se registró": al encolar (POD, fallida, reporte), un mismo gesto breve de confirmación (ícono success + pulso
  del pie) en vez de solo el snack. Encapsular en el `PrimaryActionFooter` (estado `justSubmitted`) para que
  todas las pantallas lo hereden gratis.
- Sin bloquear: el gesto es cosmético sobre el "Registrado." que ya es instantáneo (offline-invisible intacto).

---

## SECCIÓN B — Modo oscuro: decidir y cerrar (P0 de riesgo)

Esto es **P0 por riesgo**, no por estética: hoy el chofer puede estar viendo de noche un tema sin auditar.

### B.1 Decisión del dueño: ¿oscuro sí o no? · S · P0 — ✅ DECIDIDO (17-dic): SOPORTAR OSCURO
- **Opción 1 — fijar en claro** (`themeMode: ThemeMode.light`): descartada.
- **Opción 2 — soportar oscuro de verdad (ELEGIDA):** se mantiene `.system` y se **audita** el tema oscuro
  (B.2) para que mapa/firma/foto/estados sean legibles de noche. Evaluar además un toggle propio en Ajustes
  (claro/oscuro/sistema) para que el chofer lo fije a mano.

### B.2 Auditoría dirigida de oscuro · M · P1
- Revisar legibilidad en oscuro de: mapa + tiles OSM + trazo de ruta + marcador, firma en pantalla, preview de
  foto de POD, `StatusPill`/colores de estado, `warning` ámbar sobre fondo oscuro, el rojo de marca.
- `testOnScreens` con `Brightness.dark` para las pantallas críticas (chofer POD/mapa, login, inicio).

---

## SECCIÓN C — Cerrar lo diferido del roadmap 1 (P1)

### C.1 Accesibilidad textScale 1.3 · M · P1
- Verificar y arreglar desbordes con textScale 1.3 del sistema + `fontSizeFactor 1.1` interno en
  `GreetingHeader` y `HeroTaskCard` (títulos BarlowCondensed 800). Cerrar con `withTextScale(1.3)` en
  `testOnScreens` para esas dos y para las pantalla-héroe del chofer.
- Barrido liviano: grep de `Text(` con `maxLines:` sin `overflow:` en encabezados.

### C.2 Solape de `session.restore()` en arranque · S · P2
- `main.dart`: solapar `sessionProvider.restore()` con las lecturas de secure-storage (deviceId/highContrast)
  dentro del bloque `.wait`, instrumentando antes/después para medir el ahorro real. Bajo impacto; hacerlo solo
  si el arranque se siente lento en dispositivo.

---

## SECCIÓN D — Consistencia de estados (vacío / carga / error) (P1)

Los componentes existen (`AsyncValueView`, `EmptyState`, `BrandLoader`, `StatusPill`). El roadmap 1 ya cazó
spinners grises sueltos (2FA, avisos, crew, assign_lane). Falta el **barrido sistemático** sobre ~70 pantallas.

### D.1 Barrido anti-spinner-gris y anti-pantalla-rota · M · P1
- Grep de `CircularProgressIndicator` y `LinearProgressIndicator` fuera de `brand_loader.dart`/`AppWizard`;
  cada uno → `BrandLoader`/`BrandButtonSpinner` o estado del tema.
- Grep de `.error` / `catch` en `presentation/` que pinten texto crudo de error en vez de `AsyncValueView`
  (que ya degrada 403 out-of-scope y muestra copy humano).
- Confirmar que ninguna lista grande quedó con `ListView(children:)` eager (el roadmap 1 arregló
  `dispatch_lines`; barrer el resto).

### D.2 Estados vacíos que enseñan · S · P2
- Revisar que cada `EmptyState` diga **qué hacer**, no solo "No hay nada" (p. ej. "Todavía no escaneaste ningún
  producto. Tocá Escanear para empezar."). Es el sustituto correcto del onboarding para gente que no entiende de
  apps: la pantalla se explica sola en el momento, sin tutorial previo.

---

## SECCIÓN E — Avisos, Ajustes y Perfil (P2)

El roadmap 1 solo agregó el badge de no leídos. Las pantallas de lectura/configuración no se rediseñaron.

### E.1 Lectura de Avisos · M · P2
- `notifications/inbox_screen.dart` + `notification_detail_screen.dart` + `notifications_list_screen.dart`:
  jerarquía de lectura (no leído destacado, fecha humana "hace 2 h", acción clara si el aviso lleva a algo),
  marcar leído al abrir, vaciar sin fricción. Sin chat (decisión firme).

### E.2 Ajustes y Perfil · M · P2
- `settings/settings_screen.dart`: agrupar en secciones legibles (Cuenta, Dispositivo/sesión, Impresoras,
  Accesibilidad con el toggle de alto contraste — y de oscuro si gana la Opción 2 de B.1). Lenguaje llano, sin
  opciones que el personal de campo no necesita.
- Perfil: una ficha simple (quién sos, tu tienda/ciudad, tu rol en palabras) — hoy disperso.

---

## SECCIÓN F — Búsqueda y consulta unificadas (P2)

### F.1 Un solo patrón de búsqueda · M · P2
- Hay varias búsquedas (consultar pedido, SKU en bodega, listas paginadas con `paged_search_list.dart`).
  Unificar el patrón: campo grande arriba, resultados legibles con nombre humano (no UUID, no "SKU" crudo —
  ver memoria de vocabulario), vacío que enseña, sin jerga. `order_lookup` y `sku_location` como primeros.

### F.2 Resultados sin jerga · S · P3
- Cerrar lo que el roadmap 1 dejó por costo marginal: prefijos "Producto"/"Pedido" donde todavía aparece un
  código crudo como título, de forma consistente con el helper `readableOrderReference` ya existente.

---

## SECCIÓN G — Navegación y arquitectura visual (P2)

### G.1 Barra flotante y "atrás" consistentes · S · P2
- Revisar que el "atrás" del sistema y el de la UI hagan lo mismo en todos los flujos (los wizards ya retroceden
  un paso por `PopScope`); que la barra flotante preserve estado de pestaña y no reinicie scroll al volver.

### G.2 Encabezados consistentes · S · P3
- Un solo patrón de encabezado de pantalla (título + subtítulo opcional + acción), hoy desigual entre clústeres
  (admin vs. chofer vs. tienda). Extraer un `ScreenHeader` si se repite lo suficiente.

---

## SECCIÓN H — Dependencias del backend (derivar en paralelo)

Este roadmap es casi todo app-side (motion, tema, consistencia, copy). Lo único que podría tocar al backend:

- **Avisos (E.1):** si se quiere "hace 2 h" fiable y estado leído/no-leído sincronizado entre dispositivos,
  confirmar que el backend expone `created_at` y un marcador de leído por usuario (si no, la app lo maneja local).
- Nada de esto bloquea: la app degrada con lo que ya tiene. Derivar solo si E.1 lo pide, por doc en
  `docs/backend-requests/` + mensaje a la sesión del backend (ver skill `backend-coordination`).

---

## Orden de ejecución (fases)

**Fase 0 — Riesgo primero (tu decisión):** B.1 modo oscuro (fijar claro o decidir auditar). 1 línea si fijás claro.

**Fase 1 — Se siente DisTrack:** A.1 transiciones de marca, A.3 microinteracción de resultado, D.1 barrido
anti-spinner/anti-pantalla-rota.

**Fase 2 — Cerrar lo diferido:** C.1 accesibilidad 1.3, C.2 session.restore (si se siente lento), B.2 auditoría
oscuro (solo si elegiste Opción 2).

**Fase 3 — Pulido de pantallas secundarias:** E.1 Avisos, E.2 Ajustes/Perfil, A.2 hero inicio→tarea.

**Fase 4 — Transversal fino:** D.2 estados vacíos que enseñan, F.1/F.2 búsqueda, G.1/G.2 navegación/encabezados.

**Definición de terminado por fase (lo corrés vos):** `dart format lib test` → `flutter analyze` →
`flutter test <carpeta>` → `flutter test`, con números. Cada pantalla/componente tocado: widget test +
`testOnScreens` (4 tamaños, textScale 1.3; y `Brightness.dark` si gana la Opción 2 de B.1). Yo entrego
static-verificado con `getDiagnostics` y los comandos; la suite la corrés vos (regla de la casa "quién ejecuta").
