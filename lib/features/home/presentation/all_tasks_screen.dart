import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/session.dart';
import '../../../core/auth/user_role.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/adaptive_card_rows.dart';
import '../../../core/layout/nav_clearance.dart';
import '../../../core/navigation/feature_tasks.dart';
import '../../../core/navigation/role_task.dart';
import '../../../core/navigation/task_phase.dart';
import '../../../core/widgets/empty_state.dart';
import 'widgets/big_action_tile.dart';

/// Pestaña "Tareas": TODAS las acciones del rol en grande, para quien quiere el
/// menú completo (el Inicio muestra solo lo principal).
///
/// Responsive: una columna en teléfono, dos o tres en tablet
/// ([SliverAdaptiveCardRows], sin alto fijo → no se deforma con letra grande),
/// y el contenido se centra con un ancho máximo en tablets anchas.
class AllTasksScreen extends ConsumerWidget {
  const AllTasksScreen({super.key});

  /// Ancho máximo del contenido para que no se estire en tablets anchas.
  static const double _maxWidth = 1080;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Session? session = ref.watch(sessionProvider);
    if (session == null) {
      return const SizedBox.shrink();
    }
    // Todas las tareas visibles para la sesión (rol + permiso) menos "Ajustes":
    // eso vive en la pestaña Perfil.
    final tasks = visibleTasksFor(
      session,
      ref.watch(featureTasksProvider),
    ).where((t) => t.id != 'settings').toList();

    final width = MediaQuery.sizeOf(context).width;
    final sidePadding = width > _maxWidth + 32 ? (width - _maxWidth) / 2 : 16.0;

    // El chofer (que absorbió la preparación) tiene muchas acciones: se agrupan
    // por momento del día (Preparar → Cargar → Salir → Cierre) para que el menú
    // no sea una lista larga y plana. El resto de los roles ve sus tareas sin
    // agrupar (tienen pocas).
    final grouped = session.role == UserRole.driver;

    return Scaffold(
      appBar: AppBar(title: const Text('Tareas')),
      body: tasks.isEmpty
          ? const EmptyState(
              icon: AppIcon.inbox,
              title: 'Sin tareas por ahora',
              message: 'No hay flujos disponibles para este rol todavía.',
            )
          : CustomScrollView(
              slivers: grouped
                  ? _groupedSlivers(context, tasks, sidePadding)
                  : [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          sidePadding,
                          16,
                          sidePadding,
                          navScrollBottomPadding(context),
                        ),
                        sliver: SliverAdaptiveCardRows(
                          itemCount: tasks.length,
                          maxColumns: 3,
                          itemBuilder: (context, i) => _Tile(task: tasks[i]),
                        ),
                      ),
                    ],
            ),
    );
  }

  /// Tareas agrupadas por [TaskPhase] en orden, cada bloque con su título. Las
  /// tareas sin fase (p. ej. "Consultar pedido") van en un bloque final "Más".
  List<Widget> _groupedSlivers(
    BuildContext context,
    List<RoleTask> tasks,
    double sidePadding,
  ) {
    final slivers = <Widget>[];
    var first = true;

    void addGroup(String title, List<RoleTask> items) {
      if (items.isEmpty) return;
      slivers.add(
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            sidePadding,
            first ? 16 : 24,
            sidePadding,
            8,
          ),
          sliver: SliverToBoxAdapter(child: _GroupTitle(title: title)),
        ),
      );
      slivers.add(
        SliverPadding(
          padding: EdgeInsets.fromLTRB(sidePadding, 0, sidePadding, 0),
          sliver: SliverAdaptiveCardRows(
            itemCount: items.length,
            maxColumns: 3,
            itemBuilder: (context, i) => _Tile(task: items[i]),
          ),
        ),
      );
      first = false;
    }

    for (final phase in TaskPhase.values) {
      addGroup(phase.label, tasks.where((t) => t.phase == phase).toList());
    }
    addGroup('Más', tasks.where((t) => t.phase == null).toList());

    // Espacio final para que la última fila no quede bajo la barra flotante.
    slivers.add(
      SliverToBoxAdapter(
        child: SizedBox(height: navScrollBottomPadding(context)),
      ),
    );
    return slivers;
  }
}

/// Título de un bloque de tareas (momento del día).
class _GroupTitle extends StatelessWidget {
  const _GroupTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w800,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// Un tile que navega a la ruta de la tarea (pantalla completa sobre el shell).
class _Tile extends StatelessWidget {
  const _Tile({required this.task});

  final RoleTask task;

  @override
  Widget build(BuildContext context) {
    return BigActionTile(
      label: task.label,
      subtitle: task.subtitle,
      appIcon: task.appIcon,
      accent: task.accent,
      onTap: () => context.push(task.route),
    );
  }
}
