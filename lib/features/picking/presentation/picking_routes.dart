import 'package:go_router/go_router.dart';

import '../../../core/api/models/shipment.dart';
import '../../../core/auth/user_role.dart';
import '../../../core/icons/icons.dart';
import '../../../core/navigation/role_task.dart';
import '../../../core/navigation/task_phase.dart';
import 'order_preparation_screen.dart';
import 'orders_worklist_screen.dart';
import 'prepare_order_screen.dart';

/// Tarjetas de preparación/andén en el inicio.
/// Acción principal: la worklist de pedidos por preparar. Se conserva el
/// ingreso/escaneo manual del número de pedido como acción secundaria.
///
/// El CHOFER absorbió al preparador (dic-2026): estas tareas van bajo
/// `UserRole.driver`. No llevan `accent:true` para no competir con la acción
/// central del chofer (entrega en curso).
const List<RoleTask> pickingTasks = [
  RoleTask(
    id: 'picking-orders',
    label: 'Pedidos por preparar',
    subtitle: 'Lista de pedidos para armar y cargar',
    appIcon: AppIcon.orders,
    route: '/picking/orders',
    roles: {UserRole.driver},
    phase: TaskPhase.prepare,
  ),
  RoleTask(
    id: 'picking-prepare',
    label: 'Ingresar pedido',
    subtitle: 'Escanear o escribir el número de pedido',
    appIcon: AppIcon.scan,
    route: '/picking/prepare',
    roles: {UserRole.driver},
    phase: TaskPhase.prepare,
  ),
];

/// Rutas go_router del feature de preparación.
final List<RouteBase> pickingRoutes = [
  GoRoute(
    path: '/picking/orders',
    builder: (context, state) => const OrdersWorklistScreen(),
  ),
  GoRoute(
    path: '/picking/prepare',
    builder: (context, state) => const PrepareOrderScreen(),
  ),
  GoRoute(
    path: '/picking/order/:orderNumber',
    builder: (context, state) => OrderPreparationScreen(
      orderNumber: state.pathParameters['orderNumber']!,
      // El envío de la lista, para saber si ya tiene camión asignado.
      shipment: state.extra is Shipment ? state.extra! as Shipment : null,
    ),
  ),
];
