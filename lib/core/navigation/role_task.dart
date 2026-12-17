import 'package:flutter/material.dart';

import '../auth/user_role.dart';
import '../icons/icons.dart';
import 'task_phase.dart';

/// Una tarjeta de acción en el inicio del rol. Cada feature aporta las suyas y
/// el inicio las filtra por el rol de la sesión.
@immutable
class RoleTask {
  const RoleTask({
    required this.id,
    required this.label,
    required this.appIcon,
    required this.route,
    required this.roles,
    this.subtitle,
    this.accent = false,
    this.requiredAbility,
    this.phase,
  });

  final String id;
  final String label;
  final String? subtitle;

  /// Ícono animado DisTrack de la acción (botón central, tarjeta héroe, tiles).
  final AppIcon appIcon;

  /// Ruta go_router a la que navega la tarjeta.
  final String route;

  /// Roles que ven esta tarjeta.
  final Set<UserRole> roles;

  /// Permiso (ability) del token requerido para ver esta tarjeta, p. ej.
  /// `'execution:write'`. Opcional: si es `null`, la tarjeta se filtra solo por
  /// rol. El gating por permiso es seguro: el inicio solo oculta por ability
  /// cuando la sesión tiene abilities cargadas (ver [RoleHomeScreen]).
  final String? requiredAbility;

  /// Resalta la tarjeta como acción principal del rol.
  final bool accent;

  /// Momento del día (solo chofer): agrupa el menú en Preparar/Cargar/Salir/
  /// Cierre. Null en el resto de los roles → se muestra sin agrupar.
  final TaskPhase? phase;

  bool visibleFor(UserRole role) => roles.contains(role);
}
