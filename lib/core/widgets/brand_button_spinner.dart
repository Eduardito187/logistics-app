import 'package:flutter/material.dart';

import '../icons/icons.dart';

/// Indicador "procesando…" de marca para botones async: el ícono DisTrack
/// "sincronizando" animado en loop, en vez del `CircularProgressIndicator` gris
/// plano. Único spinner para todos los botones que esperan una acción (login,
/// 2FA, avisos, etc.), así se ven iguales en toda la app.
class BrandButtonSpinner extends StatelessWidget {
  const BrandButtonSpinner({this.size = 22, this.color, super.key});

  /// Alto/ancho del ícono. 22 entra cómodo en un botón de 48–56 dp.
  final double size;

  /// Color del trazo. Por defecto el del contenido sobre un botón relleno
  /// (blanco en claro), pasá el tuyo para un botón de texto/outline.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size + 2,
      width: size + 2,
      child: AnimatedAppIcon(
        AppIcon.syncing,
        state: AppIconState.loading,
        size: size,
        color: color ?? Colors.white,
        excludeFromSemantics: true,
      ),
    );
  }
}
