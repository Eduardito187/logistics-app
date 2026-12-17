import '../icons/icons.dart';

/// Roles de la app interna. La vista de inicio y los flujos disponibles dependen del rol.
enum UserRole {
  driver(
    label: 'Chofer',
    backendKey: 'chofer',
    icon: AppIcon.deliver,
    tasks: [
      'Checklist pre-salida del camión',
      'Ruta del día y navegación con un toque',
      'Descarga guiada por parada',
      'Entrega con QR del cliente y foto',
      'Entregas fallidas con motivo y foto',
    ],
  ),
  picker(
    label: 'Preparador',
    backendKey: 'preparador',
    icon: AppIcon.scan,
    tasks: [
      'Escanear EAN e imprimir la etiqueta',
      'Asignar carril y posición de carga',
      'Carga validada del camión',
    ],
  ),
  store(
    label: 'Tienda',
    backendKey: 'tienda',
    icon: AppIcon.pickupStore,
    tasks: [
      'Recojo en tienda: entrega al cliente',
      'Consultar el estado de un pedido',
    ],
  ),
  carrier(
    label: 'Transportista externo',
    backendKey: 'transportista',
    icon: AppIcon.handshake,
    tasks: ['Escanear al recoger', 'Escanear al entregar'],
  ),

  /// Tripulante: ayudante que va en el camión con el chofer. Rol de SOLO
  /// lectura. Ve los envíos del camión al que lo asignaron (programados o en
  /// curso), consulta pedidos escaneando la etiqueta, y tiene avisos y perfil.
  /// No carga, no entrega, no asigna: esas acciones son del chofer.
  crewMember(
    label: 'Tripulante',
    backendKey: 'tripulante',
    icon: AppIcon.deliver,
    tasks: [
      'Envíos del camión en el que vas (programados y en curso)',
      'Consultar un pedido escaneando su etiqueta',
      'Avisos y perfil',
    ],
  ),

  supervisor(
    label: 'Supervisor',
    backendKey: 'supervisor',
    icon: AppIcon.supervisor,
    tasks: ['Rutas en curso y alertas', 'Incidencias en campo'],
  ),

  /// Planificador: arma el día. Genera la planificación, ajusta qué pedido va
  /// en qué camión y en qué orden, y PUBLICA los planes para que el preparador
  /// y el chofer los vean. También reprograma y maneja el calendario.
  planner(
    label: 'Planificador',
    backendKey: 'planificador',
    icon: AppIcon.plans,
    tasks: [
      'Planificar el día y publicar los planes',
      'Asignar pedidos a camiones y ordenar paradas',
      'Reprogramar pedidos y fechas de entrega',
    ],
  ),

  /// Administrador: ve y gestiona TODA la operación (envíos, rutas, flota en
  /// vivo, camiones, personal). Hereda las pantallas del supervisor y suma las
  /// de administración (`lib/features/admin/`).
  admin(
    label: 'Administrador',
    backendKey: 'admin',
    icon: AppIcon.supervisor,
    tasks: [
      'Flota en vivo a nivel nacional',
      'Envíos, rutas y reprogramaciones',
      'Camiones y mantenimiento',
      'Personal, documentos y asignaciones',
    ],
  );

  const UserRole({
    required this.label,
    required this.backendKey,
    required this.icon,
    required this.tasks,
  });

  final String label;

  /// Clave del rol tal como la devuelve el backend (`App\Enums\Role`).
  final String backendKey;

  /// Ícono animado DisTrack del rol.
  final AppIcon icon;

  /// Flujos que este rol tendrá en la app (Fase 1). Se muestran en su pantalla de inicio.
  final List<String> tasks;

  /// Claves de rol del backend que la app ABSORBIÓ en el chofer (preparador y
  /// tripulante): el backend las sigue emitiendo, pero ya no son roles de la app
  /// (decisión del dueño, dic-2026, "por temas de seguridad"). Una cuenta cuyo
  /// ÚNICO rol operativo es uno de estos NO puede iniciar sesión (ver
  /// [firstOperational] y la excepción de login): sus flujos los hace el chofer.
  static const Set<String> absorbedRoleKeys = {'preparador', 'tripulante'};

  /// ¿Este rol usa la impresora Zebra de etiquetas? El chofer (que ahora prepara
  /// e imprime al escanear, absorbe al preparador) y el supervisor/admin
  /// (reimpresiones); al resto no se le muestra.
  bool get usesLabelPrinter =>
      this == UserRole.driver ||
      this == UserRole.supervisor ||
      this == UserRole.admin;

  /// ¿Ve la operación completa (tablero, flota, rutas, alertas)? Supervisor y
  /// administrador comparten esas pantallas.
  bool get seesOperations =>
      this == UserRole.supervisor || this == UserRole.admin;

  /// ¿Puede planificar (generar, ajustar y publicar planes)? El planificador
  /// y el administrador. El supervisor solo monitorea.
  bool get canPlan => this == UserRole.planner || this == UserRole.admin;

  /// Mapea una clave de rol del backend al rol de la app, o `null` si no es un
  /// rol de la app.
  static UserRole? fromBackendKey(String key) {
    for (final role in values) {
      if (role.backendKey == key) return role;
    }
    return null;
  }

  /// Elige el primer rol operativo de la lista de roles del usuario.
  ///
  /// Un usuario con `admin` entra SIEMPRE como administrador aunque además
  /// tenga otro rol: es la vista que contiene a las demás.
  ///
  /// Los roles ABSORBIDOS ([absorbedRoleKeys]) se saltan: ya no entran a la app.
  /// Así un chofer que además tenga `preparador` entra como chofer (y hace la
  /// preparación desde ahí); una cuenta cuyo único rol es `preparador`/
  /// `tripulante` resuelve `null` y el login se bloquea (ver [isAbsorbedOnly]).
  static UserRole? firstOperational(Iterable<String> roleKeys) {
    if (roleKeys.contains(UserRole.admin.backendKey)) return UserRole.admin;
    for (final key in roleKeys) {
      if (absorbedRoleKeys.contains(key)) continue;
      final role = fromBackendKey(key);
      if (role != null) return role;
    }
    return null;
  }

  /// `true` si el usuario trae algún rol absorbido y NINGÚN rol operativo de la
  /// app: su login se bloquea con un mensaje propio (distinto del genérico "sin
  /// rol"), porque la cuenta debe migrarse a chofer en el backend.
  static bool isAbsorbedOnly(Iterable<String> roleKeys) {
    final hasAbsorbed = roleKeys.any(absorbedRoleKeys.contains);
    return hasAbsorbed && firstOperational(roleKeys) == null;
  }
}
