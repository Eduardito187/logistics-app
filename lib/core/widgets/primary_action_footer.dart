import 'package:flutter/material.dart';

import '../icons/icons.dart';
import '../theme/app_colors.dart';
import 'app_snack.dart';
import 'brand_button_spinner.dart';

/// Pie de acción fijo compartido: un botón principal de 56 dp pegado al borde
/// inferior (como `bottomNavigationBar`), con una línea ámbar "Falta: …" encima
/// cuando el flujo está incompleto.
///
/// Reemplaza el patrón que varias pantallas de chofer/tienda reinventaban a mano
/// (Material elevation 8 + SafeArea + Column con el "qué falta" + botón). Regla
/// del dueño que encapsula: el botón **nunca queda gris y mudo** por un paso
/// faltante — si falta algo, al tocarlo se avisa QUÉ falta; solo se deshabilita
/// mientras la acción está en curso ([busy]).
///
/// Uso típico:
/// ```dart
/// Scaffold(
///   bottomNavigationBar: PrimaryActionFooter(
///     label: 'Registrar entrega',
///     icon: AppIcon.success,
///     busy: _busy,
///     missingText: missing.isEmpty ? null : 'Falta: ${missing.join(', ')}.',
///     onPressed: _register,
///   ),
///   body: ...,
/// )
/// ```
class PrimaryActionFooter extends StatelessWidget {
  const PrimaryActionFooter({
    required this.label,
    required this.onPressed,
    this.icon,
    this.showIcon = true,
    this.busy = false,
    this.missingText,
    this.bottomClearance = kBottomActionClearance,
    this.secondary,
    this.backgroundColor,
    super.key,
  });

  /// Texto del botón principal.
  final String label;

  /// Acción al tocar el botón cuando NO falta nada. Si [missingText] no es null,
  /// el botón sigue habilitado y al tocarlo avisa qué falta en vez de ejecutar.
  final VoidCallback onPressed;

  /// Ícono del botón (por defecto "Hecho"). En [busy] se anima como "loading".
  final AppIcon? icon;

  /// Si es false, el botón va SIN ícono (solo texto), p. ej. en el login. El
  /// indicador de [busy] pasa a ser el spinner de marca dentro del botón.
  final bool showIcon;

  /// Mientras la acción está en curso: deshabilita el botón y muestra el spinner
  /// de marca. Es la ÚNICA razón por la que el botón se deshabilita.
  final bool busy;

  /// Lo que falta para completar, en lenguaje simple (ej. "Falta: la firma del
  /// cliente."). Si no es null, se muestra en ámbar arriba del botón y, al tocar,
  /// se repite como aviso. Null = todo listo.
  final String? missingText;

  /// Margen inferior del aviso flotante para que no lo tape este pie.
  final double bottomClearance;

  /// Acción secundaria opcional (ej. "Cancelar"), arriba del botón principal.
  final Widget? secondary;

  /// Color de fondo del botón principal. `null` = color de marca del tema. Se
  /// usa para acciones destructivas (ej. "Registrar entrega fallida"), que van
  /// en rojo peligro sin perder la regla de "nunca gris y mudo".
  final Color? backgroundColor;

  /// Qué hace el botón al tocarlo: nada mientras [busy]; si falta algo avisa
  /// QUÉ falta; si no, ejecuta [onPressed].
  VoidCallback? _tap(BuildContext context) {
    if (busy) return null;
    return () {
      final missing = missingText;
      if (missing != null) {
        showInfoSnack(context, missing, bottomClearance: bottomClearance);
        return;
      }
      onPressed();
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      elevation: 8,
      color: theme.colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (missingText != null) ...[
                Text(
                  missingText!,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.warning,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              if (secondary != null) ...[secondary!, const SizedBox(height: 8)],
              SizedBox(
                height: 56,
                // No se deshabilita por pasos faltantes (solo mientras [busy]):
                // si falta algo, al tocarlo se avisa QUÉ falta.
                child: showIcon
                    ? FilledButton.icon(
                        onPressed: _tap(context),
                        style: backgroundColor == null
                            ? null
                            : FilledButton.styleFrom(
                                backgroundColor: backgroundColor,
                              ),
                        icon: AnimatedAppIcon(
                          icon ?? AppIcon.check,
                          state: busy
                              ? AppIconState.loading
                              : AppIconState.idle,
                        ),
                        label: Text(label),
                      )
                    : FilledButton(
                        onPressed: _tap(context),
                        style: backgroundColor == null
                            ? null
                            : FilledButton.styleFrom(
                                backgroundColor: backgroundColor,
                              ),
                        child: busy ? const BrandButtonSpinner() : Text(label),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
