import 'package:go_router/go_router.dart';

import '../../../core/api/models/plan.dart';
import '../../../core/auth/user_role.dart';
import '../../../core/icons/icons.dart';
import '../../../core/navigation/role_task.dart';
import 'cod_screen.dart';
import 'planning_actions_screen.dart';
import 'reschedule_screen.dart';
import 'service_level_screen.dart';
import 'supervisor_alerts_screen.dart';
import 'supervisor_dashboard_screen.dart';
import 'supervisor_fleet_screen.dart';
import 'supervisor_kpis_screen.dart';
import 'supervisor_plan_detail_screen.dart';
import 'supervisor_plans_screen.dart';
import 'trip_builder_screen.dart';

/// Tarjetas de inicio del rol supervisor (torre de control en el bolsillo).
const List<RoleTask> supervisorTasks = [
  RoleTask(
    id: 'sup-dashboard',
    label: 'Tablero del día',
    appIcon: AppIcon.dashboard,
    route: '/supervisor/dashboard',
    roles: {UserRole.supervisor, UserRole.planner, UserRole.admin},
    accent: true,
  ),
  RoleTask(
    id: 'sup-fleet',
    label: 'Flota en vivo',
    appIcon: AppIcon.fleet,
    route: '/supervisor/fleet',
    roles: {UserRole.supervisor, UserRole.planner, UserRole.admin},
  ),
  // Tablero de indicadores del día (cumplimiento, a tiempo, fallidas por
  // motivo…) más el resumen de envíos. Lectura de oficina.
  RoleTask(
    id: 'sup-kpis',
    label: 'KPIs del día',
    subtitle: 'Indicadores y resumen de envíos',
    appIcon: AppIcon.vehicleSummary,
    route: '/supervisor/kpis',
    roles: {UserRole.supervisor, UserRole.planner, UserRole.admin},
  ),
  // Reprogramar entregas (un camión, una ciudad o pedidos puntuales). El
  // supervisor ve la vista previa; planificador y admin además aplican (el
  // backend decide según el rol y el alcance).
  RoleTask(
    id: 'sup-reschedule',
    label: 'Reprogramar envíos',
    subtitle: 'Mover entregas a otra fecha',
    appIcon: AppIcon.myDay,
    route: '/supervisor/reschedule',
    roles: {UserRole.supervisor, UserRole.planner, UserRole.admin},
  ),
  // El supervisor MIRA las rutas; planificador y administrador además las
  // arman y publican (misma pantalla, con las acciones según el rol).
  RoleTask(
    id: 'sup-plans',
    label: 'Rutas en curso',
    appIcon: AppIcon.plans,
    route: '/supervisor/plans',
    roles: {UserRole.supervisor},
  ),
  // CREAR/gestionar la planificación del día (pantalla propia, no el listado):
  // planificar automático, armar un viaje y publicar.
  RoleTask(
    id: 'plan-day',
    label: 'Planificación',
    subtitle: 'Planificar el día y publicar',
    appIcon: AppIcon.plans,
    route: '/supervisor/planning',
    roles: {UserRole.planner, UserRole.admin},
  ),
  RoleTask(
    id: 'plan-trip',
    label: 'Armar un viaje',
    subtitle: 'Qué pedidos lleva cada camión',
    appIcon: AppIcon.route,
    route: '/supervisor/trips/new',
    roles: {UserRole.planner, UserRole.admin},
  ),
  RoleTask(
    id: 'sup-alerts',
    label: 'Alertas',
    appIcon: AppIcon.roleAlerts,
    route: '/supervisor/alerts',
    roles: {UserRole.supervisor, UserRole.admin},
  ),
];

/// Rutas go_router del rol supervisor.
final List<RouteBase> supervisorRoutes = [
  GoRoute(
    path: '/supervisor/dashboard',
    builder: (context, state) => const SupervisorDashboardScreen(),
  ),
  GoRoute(
    path: '/supervisor/fleet',
    builder: (context, state) => const SupervisorFleetScreen(),
  ),
  GoRoute(
    path: '/supervisor/kpis',
    builder: (context, state) => const SupervisorKpisScreen(),
  ),
  // Reprogramación. `extra` (opcional) = pedidos puntuales ya seleccionados.
  GoRoute(
    path: '/supervisor/reschedule',
    builder: (context, state) {
      final extra = state.extra;
      return SupervisorRescheduleScreen(
        shipmentIds: extra is RescheduleArgs
            ? extra.shipmentIds
            : const <String>[],
      );
    },
  ),
  // Acciones sobre un envío puntual. Se abren con el id del envío (desde su
  // ficha); `extra` (opcional) prellena el valor vigente.
  GoRoute(
    path: '/supervisor/shipments/:shipmentId/service-level',
    builder: (context, state) {
      final extra = state.extra;
      return SupervisorServiceLevelScreen(
        shipmentId: state.pathParameters['shipmentId']!,
        initialLevel: extra is ServiceLevelArgs ? extra.level : null,
        initialSlaMinutes: extra is ServiceLevelArgs ? extra.slaMinutes : null,
      );
    },
  ),
  GoRoute(
    path: '/supervisor/shipments/:shipmentId/cod',
    builder: (context, state) {
      final extra = state.extra;
      return SupervisorCodScreen(
        shipmentId: state.pathParameters['shipmentId']!,
        initialAmountCents: extra is CodArgs ? extra.amountCents : null,
        initialCurrency: extra is CodArgs ? extra.currency : null,
      );
    },
  ),
  GoRoute(
    path: '/supervisor/plans',
    builder: (context, state) => const SupervisorPlansScreen(),
  ),
  GoRoute(
    path: '/supervisor/planning',
    builder: (context, state) => const PlanningActionsScreen(),
  ),
  GoRoute(
    path: '/supervisor/trips/new',
    builder: (context, state) => const TripBuilderScreen(),
  ),
  GoRoute(
    path: '/supervisor/alerts',
    builder: (context, state) => const SupervisorAlertsScreen(),
  ),
  // Detalle (solo lectura) de un plan de ruta por id. `extra` (opcional) es
  // el plan de la lista: el detalle lo muestra al instante sin spinner.
  GoRoute(
    path: '/supervisor/plans/:planId',
    builder: (context, state) {
      final extra = state.extra;
      return SupervisorPlanDetailScreen(
        planId: state.pathParameters['planId']!,
        initial: extra is Plan ? extra : null,
      );
    },
  ),
];
