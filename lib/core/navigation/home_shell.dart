import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../push/local_alerts.dart';
import '../realtime/realtime_hub.dart';
import '../../features/notifications/data/datasources/inbox_remote_data_source.dart';
import '../../features/notifications/presentation/controllers/inbox_alerts.dart';
import '../../features/carrier/presentation/carrier_pickup_screen.dart';
import '../../features/crew/presentation/crew_shipments_screen.dart';
import '../../features/driver/presentation/active_delivery_screen.dart';
import '../../features/home/presentation/all_tasks_screen.dart';
import '../../features/home/presentation/role_home_screen.dart';
import '../../features/notifications/presentation/notifications_list_screen.dart';
import '../../features/picking/presentation/orders_worklist_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/store/presentation/counter_pickup_screen.dart';
import '../../features/supervisor/presentation/supervisor_dashboard_screen.dart';
import '../../features/supervisor/presentation/supervisor_plans_screen.dart';
import '../auth/session.dart';
import '../auth/user_role.dart';
import '../icons/icons.dart';
import '../widgets/floating_pill_nav_bar.dart';
import 'app_nav.dart';
import 'feature_tasks.dart';

/// Pantalla "acción principal" del rol, que ocupa la PESTAÑA CENTRAL del shell.
Widget _centerScreenFor(UserRole role) {
  switch (role) {
    case UserRole.driver:
      return const ActiveDeliveryScreen();
    case UserRole.picker:
      return const OrdersWorklistScreen();
    case UserRole.store:
      // La tienda solo entrega al cliente final (la llegada la marca el
      // chofer): su acción principal es el recojo.
      return const CounterPickupScreen();
    case UserRole.carrier:
      return const CarrierPickupScreen();
    case UserRole.crewMember:
      // Tripulante: su acción principal es ver los envíos del camión (lectura).
      return const CrewShipmentsScreen();
    case UserRole.planner:
      return const SupervisorPlansScreen();
    case UserRole.supervisor || UserRole.admin:
      return const SupervisorDashboardScreen();
  }
}

/// Caparazón de las pantallas principales. CINCO pestañas en un [IndexedStack]
/// (Inicio, Tareas, Centro, Avisos, Perfil): tocar cualquiera —incluida la
/// central— cambia el contenido EN LA MISMA PANTALLA (no redirige). La barra
/// FLOTA por encima del contenido (`extendBody: true`), transparente, sin tapar
/// con una banda de fondo.
///
/// La pestaña central (pantalla del rol, puede ser pesada: GPS/mapa) se arma
/// SOLO cuando está seleccionada, para no correr en segundo plano.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  @override
  Widget build(BuildContext context) {
    final Session? session = ref.watch(sessionProvider);
    // Conexión de tiempo real mientras el usuario está adentro (si el entorno
    // tiene sockets; si no, no hace nada).
    ref.watch(realtimeHubProvider);
    // Un aviso que llega por tiempo real suena y aparece en la barra del
    // teléfono; al tocarlo se abre la pestaña de avisos.
    ref.watch(inboxAlertsProvider);
    ref.read(localAlertsProvider).onTap = () {
      if (mounted) ref.read(homeTabProvider.notifier).set(3);
    };
    if (session == null) {
      return const SizedBox.shrink();
    }
    final index = ref.watch(homeTabProvider);
    final tasks = ref.watch(featureTasksProvider);
    // Avisos sin leer, para el punto rojo de la pestaña "Avisos". Degradación
    // segura: sin dato (cargando/error) = 0 = sin badge. Se refresca al marcar
    // leídos (se invalida el provider) y al entrar a la bandeja.
    final unread = ref.watch(inboxUnreadCountProvider).value ?? 0;
    // Etiqueta/ícono de la pestaña central: la acción estrella del rol (con el
    // mismo gating por permiso).
    final center = centerActionFor(
      session.role,
      visibleTasksFor(session, tasks),
    );

    return Scaffold(
      // extendBody: la barra flota SOBRE el contenido (se ve a los lados y el
      // contenido pasa por debajo), no reserva una banda opaca.
      extendBody: true,
      body: IndexedStack(
        sizing: StackFit.expand,
        index: index,
        children: [
          // Inicio y Tareas son livianas: siempre vivas (estado/scroll), pero
          // con sus animaciones en PAUSA mientras no se ven: un IndexedStack
          // no apaga los tickers de las pestañas ocultas (a diferencia del
          // Navigator), y un ícono en loop seguiría dibujando sin que nadie lo
          // vea (GPU = batería).
          TickerMode(enabled: index == 0, child: const RoleHomeScreen()),
          TickerMode(enabled: index == 1, child: const AllTasksScreen()),
          // Las pesadas o con efectos al iniciar (GPS/mapa en el centro,
          // impresora Bluetooth en Perfil, polling en Avisos) se construyen
          // SOLO cuando están activas: así no corren en segundo plano al
          // arrancar (eso disparaba el permiso BT y parecía cierre).
          index == 2 ? _centerScreenFor(session.role) : const SizedBox.shrink(),
          index == 3
              ? const NotificationsListScreen()
              : const SizedBox.shrink(),
          index == 4 ? const SettingsScreen() : const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: FloatingPillNavBar(
        sideTabs: kPrimaryNavTabs,
        currentIndex: index,
        onTap: (i) => ref.read(homeTabProvider.notifier).set(i),
        centerLabel: center?.label ?? 'Acción',
        centerIcon: center?.appIcon ?? AppIcon.bolt,
        alertsBadgeCount: unread,
      ),
    );
  }
}
