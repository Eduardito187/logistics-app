/// Momento del día del chofer al que pertenece una tarea. Agrupa el menú del
/// chofer (que ahora absorbe la preparación) en bloques con sentido temporal:
/// Preparar → Cargar → Salir → Cierre. Así, aunque tenga muchas acciones, el
/// chofer ve el día ordenado en vez de una lista larga y plana.
///
/// Solo se usa para agrupar el inicio del chofer; otros roles muestran sus
/// tareas sin agrupar (su `phase` queda en null).
enum TaskPhase {
  prepare('Preparar'),
  load('Cargar'),
  depart('Salir'),
  close('Cierre');

  const TaskPhase(this.label);

  /// Título del bloque en la pantalla de Tareas.
  final String label;
}
