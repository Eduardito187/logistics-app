import 'package:flutter/material.dart';

import '../../icons/icons.dart';

/// Un paso de un [AppWizard]: UNA decisión por pantalla.
///
/// El [builder] arma el cuerpo del paso (campos, botones de escaneo, etc.). El
/// estado del formulario vive en el `State` de la pantalla que usa el wizard;
/// cuando cambia, esa pantalla hace `setState` y el wizard se reconstruye, así
/// [missingText] se re-evalúa y el botón del pie se actualiza solo.
class WizardStep {
  const WizardStep({
    required this.title,
    required this.builder,
    this.subtitle,
    this.icon,
    this.missingText,
    this.nextLabel,
  });

  /// Título del paso (encabezado grande).
  final String title;

  /// Bajada opcional que explica qué hacer en una frase simple.
  final String? subtitle;

  /// Ícono del paso (decorativo, junto al título).
  final AppIcon? icon;

  /// Cuerpo del paso.
  final WidgetBuilder builder;

  /// Qué falta para poder avanzar, en lenguaje simple (ej. "Falta: la firma.").
  /// Si devuelve null, el paso está completo. Si devuelve texto, el botón
  /// "Siguiente" NO se deshabilita: al tocarlo avisa esto (regla: nunca gris y
  /// mudo). Se evalúa en cada rebuild.
  final String? Function()? missingText;

  /// Texto propio del botón de avance para este paso (por defecto "Siguiente",
  /// o el de finalizar en el último paso).
  final String? nextLabel;
}
