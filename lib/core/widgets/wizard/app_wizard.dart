import 'package:flutter/material.dart';

import '../../icons/icons.dart';
import '../../layout/breakpoints.dart';
import '../../layout/responsive_body.dart';
import '../primary_action_footer.dart';
import 'wizard_step.dart';

/// Asistente paso a paso reutilizable: una decisión por pantalla, progreso
/// visible ("Paso N de M"), botón de avance fijo al pie que nunca queda gris y
/// mudo (si falta algo avisa qué falta). Convierte formularios/acciones largas
/// en algo liviano para gente que no entiende de apps.
///
/// Patrón de uso: la pantalla que lo usa es un `StatefulWidget` que guarda el
/// estado del formulario y arma los [WizardStep] en su `build` (las closures
/// capturan su estado). Al cambiar un campo hace `setState` → el wizard se
/// reconstruye y el botón del pie se actualiza. El wizard maneja solo el paso
/// actual y el "atrás" (un paso por vez, no una ruta por paso: así no rompe la
/// pila de navegación ni la cola offline).
///
/// Cada escritura al confirmar debe encolarse con su propia Idempotency-Key
/// (la cola offline ya lo hace): reintentar no duplica.
class AppWizard extends StatefulWidget {
  const AppWizard({
    required this.title,
    required this.steps,
    required this.onFinish,
    this.finishLabel = 'Confirmar',
    this.finishIcon = AppIcon.success,
    this.onStepChanged,
    super.key,
  });

  /// Título de la barra superior.
  final String title;

  /// Pasos en orden. El último dispara [onFinish].
  final List<WizardStep> steps;

  /// Acción final (encola/confirma). Devolver `true` cierra el asistente (pop);
  /// `false` lo deja abierto (p. ej. si falló y hay que reintentar).
  final Future<bool> Function() onFinish;

  /// Texto del botón en el último paso.
  final String finishLabel;

  /// Ícono del botón en el último paso.
  final AppIcon finishIcon;

  /// Aviso opcional cuando cambia el paso visible (índice nuevo).
  final ValueChanged<int>? onStepChanged;

  @override
  State<AppWizard> createState() => _AppWizardState();
}

class _AppWizardState extends State<AppWizard> {
  int _index = 0;
  bool _busy = false;

  bool get _isFirst => _index == 0;
  bool get _isLast => _index == widget.steps.length - 1;

  @override
  void didUpdateWidget(AppWizard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si la lista de pasos se achicó, no dejar el índice fuera de rango.
    if (_index > widget.steps.length - 1) {
      _index = widget.steps.length - 1;
    }
  }

  void _back() {
    if (_busy) return;
    if (_isFirst) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _index -= 1);
      widget.onStepChanged?.call(_index);
    }
  }

  Future<void> _next() async {
    if (_isLast) {
      setState(() => _busy = true);
      try {
        final close = await widget.onFinish();
        if (!mounted) return;
        if (close) {
          await Navigator.of(context).maybePop();
          return;
        }
      } finally {
        if (mounted) setState(() => _busy = false);
      }
    } else {
      setState(() => _index += 1);
      widget.onStepChanged?.call(_index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = widget.steps.length;
    final step = widget.steps[_index];
    final missing = step.missingText?.call();
    final nextLabel =
        step.nextLabel ?? (_isLast ? widget.finishLabel : 'Siguiente');

    return PopScope(
      // En pasos intermedios, "atrás" del sistema retrocede un paso en vez de
      // cerrar el asistente.
      canPop: _isFirst && !_busy,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          leading: BackButton(onPressed: _back),
        ),
        bottomNavigationBar: PrimaryActionFooter(
          label: nextLabel,
          icon: _isLast ? widget.finishIcon : AppIcon.arrowForward,
          busy: _busy,
          missingText: missing,
          onPressed: _next,
        ),
        body: SafeArea(
          top: false,
          child: ResponsiveBody(
            maxWidth: AppBreakpoints.maxFormWidth,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Text(
                  'Paso ${_index + 1} de $total',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: (_index + 1) / total,
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (step.icon != null) ...[
                      AnimatedAppIcon(step.icon!, size: 24),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          step.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (step.subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(step.subtitle!, style: theme.textTheme.bodyLarge),
                ],
                const SizedBox(height: 16),
                // El cuerpo del paso se reconstruye en cada rebuild del wizard.
                step.builder(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
