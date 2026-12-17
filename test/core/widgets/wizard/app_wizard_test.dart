import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/widgets/wizard/app_wizard.dart';
import 'package:logistics_app/core/widgets/wizard/wizard_step.dart';

import '../../../support/button_finders.dart';

// Asistente paso a paso reutilizable: una decisión por pantalla, "Paso N de M",
// botón de avance que avisa qué falta (nunca gris y mudo) y "atrás" que
// retrocede un paso. El estado del formulario vive en la pantalla que lo usa;
// acá se simula con un StatefulWidget que habilita/deshabilita los pasos.

/// Host de prueba: 2 pasos cuya completitud se controla con checkboxes, y un
/// último paso que al confirmar invoca [onFinish].
class _Host extends StatefulWidget {
  const _Host({required this.onFinish});
  final Future<bool> Function() onFinish;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  bool _step1Done = false;

  @override
  Widget build(BuildContext context) {
    return AppWizard(
      title: 'Asistente',
      finishLabel: 'Terminar',
      onFinish: widget.onFinish,
      steps: [
        WizardStep(
          title: 'Primer paso',
          missingText: () => _step1Done ? null : 'Falta: completá el paso 1.',
          builder: (context) => Checkbox(
            value: _step1Done,
            onChanged: (v) => setState(() => _step1Done = v ?? false),
          ),
        ),
        WizardStep(
          title: 'Segundo paso',
          builder: (context) => const Text('Contenido del paso 2'),
        ),
      ],
    );
  }
}

void main() {
  testWidgets('muestra el progreso y el título del primer paso', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: _Host(onFinish: () async => true)),
    );

    expect(find.text('Paso 1 de 2'), findsOneWidget);
    expect(find.text('Primer paso'), findsOneWidget);
    expect(find.text('Siguiente'), findsOneWidget);
  });

  testWidgets('paso incompleto: "Siguiente" avisa qué falta y NO avanza', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: _Host(onFinish: () async => true)),
    );

    // El botón está habilitado (no gris) y muestra el "Falta:" en ámbar.
    expect(find.textContaining('Falta: completá el paso 1.'), findsWidgets);
    expect(findButtonWithText<FilledButton>('Siguiente'), findsOneWidget);

    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    // Sigue en el paso 1 (no avanzó porque faltaba completarlo).
    expect(find.text('Paso 1 de 2'), findsOneWidget);
  });

  testWidgets('paso completo: avanza al segundo y muestra "Terminar"', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: _Host(onFinish: () async => true)),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    expect(find.text('Paso 2 de 2'), findsOneWidget);
    expect(find.text('Segundo paso'), findsOneWidget);
    expect(find.text('Contenido del paso 2'), findsOneWidget);
    // En el último paso, el botón pasa a ser el de finalizar.
    expect(find.text('Terminar'), findsOneWidget);
  });

  testWidgets('"atrás" retrocede un paso en vez de cerrar', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: _Host(onFinish: () async => true)),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('Paso 2 de 2'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Paso 1 de 2'), findsOneWidget);
  });

  testWidgets('el último paso confirma: invoca onFinish', (tester) async {
    var finished = false;
    await tester.pumpWidget(
      MaterialApp(
        home: _Host(
          onFinish: () async {
            finished = true;
            return true;
          },
        ),
      ),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Terminar'));
    await tester.pumpAndSettle();

    expect(finished, isTrue);
  });
}
