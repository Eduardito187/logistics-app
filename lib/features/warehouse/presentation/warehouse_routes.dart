import 'package:go_router/go_router.dart';

import '../../../core/auth/user_role.dart';
import '../../../core/icons/icons.dart';
import '../../../core/navigation/role_task.dart';
import '../../../core/navigation/task_phase.dart';
import 'sku_location_screen.dart';

/// Tarjeta de inicio del buscador de ubicación por SKU. La usa el chofer (que
/// arma los pedidos en la bodega, absorbió al preparador); el supervisor y el
/// administrador también la ven para consultar dónde está un producto.
const List<RoleTask> warehouseTasks = [
  RoleTask(
    id: 'warehouse-location',
    label: 'Ubicación por SKU',
    subtitle: 'Dónde está un producto en la bodega',
    appIcon: AppIcon.place,
    route: '/warehouse/location',
    roles: {UserRole.driver, UserRole.supervisor, UserRole.admin},
    phase: TaskPhase.prepare,
  ),
];

/// Rutas del feature de bodega, para enchufar en el router global.
final List<RouteBase> warehouseRoutes = [
  GoRoute(
    path: '/warehouse/location',
    builder: (context, state) =>
        SkuLocationScreen(initialSku: state.extra as String?),
  ),
];
