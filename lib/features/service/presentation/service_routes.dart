import 'package:go_router/go_router.dart';

import '../../../core/auth/user_role.dart';
import '../../../core/icons/icons.dart';
import '../../../core/navigation/role_task.dart';
import '../../../core/navigation/task_phase.dart';
import 'service_order_detail_screen.dart';
import 'service_orders_screen.dart';

/// Tarjeta de inicio del técnico: su agenda de órdenes de servicio (OLA 5.1).
///
/// Reutiliza el rol chofer (el técnico entra como chofer). Queda **dormida**
/// hasta que el backend emita la ability `service.view` en el token: sin ella
/// la tarjeta no se muestra (igual que el rol tripulante), así no aparece para
/// choferes que no hacen servicio técnico. El backend aún no la emite ni tiene
/// una capability de menú para esto → ver docs/backend-requests.
const List<RoleTask> serviceTasks = [
  RoleTask(
    id: 'service-orders',
    label: 'Órdenes de servicio',
    subtitle: 'Visitas técnicas: instalar, entregar, reparar',
    appIcon: AppIcon.build,
    route: '/service/orders',
    roles: {UserRole.driver},
    requiredAbility: 'service.view',
    phase: TaskPhase.depart,
  ),
];

/// Rutas go_router del feature de órdenes de servicio.
final List<RouteBase> serviceRoutes = [
  GoRoute(
    path: '/service/orders',
    builder: (context, state) => const ServiceOrdersScreen(),
  ),
  GoRoute(
    path: '/service/orders/:id',
    builder: (context, state) =>
        ServiceOrderDetailScreen(serviceOrderId: state.pathParameters['id']!),
  ),
];
