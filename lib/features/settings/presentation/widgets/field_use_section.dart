import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/icons.dart';
import '../../../../core/scanning/scan_feedback.dart';
import '../../../../core/theme/high_contrast.dart';
import '../../../../core/theme/theme_preference.dart';
import '../../../../core/widgets/section_card.dart';

/// Ajustes de uso en terreno: alto contraste para el sol y aviso al escanear.
/// Se guardan en el teléfono (no dependen de la cuenta ni de la red).
class FieldUseSection extends ConsumerWidget {
  const FieldUseSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final highContrast = ref.watch(highContrastProvider);
    final scanFeedback = ref.watch(scanFeedbackEnabledProvider);
    final themeMode = ref.watch(themeModeProvider);

    return SectionCard(
      title: 'Uso en terreno',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SwitchListTile(
            key: const Key('highContrastSwitch'),
            contentPadding: EdgeInsets.zero,
            // Activo mientras el modo sol está prendido.
            secondary: AnimatedAppIcon(
              AppIcon.sun,
              state: highContrast ? AppIconState.active : AppIconState.idle,
              excludeFromSemantics: true,
            ),
            title: const Text('Alto contraste (sol)'),
            subtitle: const Text(
              'Fondo blanco y letra negra, más fácil de leer.',
            ),
            value: highContrast,
            onChanged: (value) =>
                ref.read(highContrastProvider.notifier).set(value),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text('Tema de la pantalla'),
                ),
                SegmentedButton<ThemeMode>(
                  key: const Key('themeModeSelector'),
                  segments: const [
                    ButtonSegment(
                      value: ThemeMode.system,
                      label: Text('Automático'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      label: Text('Claro'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      label: Text('Oscuro'),
                    ),
                  ],
                  selected: {themeMode},
                  showSelectedIcon: false,
                  // Alto contraste siempre es claro: el selector no manda ahí.
                  onSelectionChanged: highContrast
                      ? null
                      : (values) => ref
                            .read(themeModeProvider.notifier)
                            .set(values.first),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    highContrast
                        ? 'Con alto contraste encendido, la pantalla queda clara.'
                        : 'Automático sigue al teléfono: claro de día, oscuro de noche.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          SwitchListTile(
            key: const Key('scanFeedbackSwitch'),
            contentPadding: EdgeInsets.zero,
            secondary: AnimatedAppIcon(
              AppIcon.vibration,
              state: scanFeedback ? AppIconState.active : AppIconState.idle,
              excludeFromSemantics: true,
            ),
            title: const Text('Vibrar y sonar al escanear'),
            subtitle: const Text(
              'Confirma cada lectura sin mirar la pantalla.',
            ),
            value: scanFeedback,
            onChanged: (value) =>
                ref.read(scanFeedbackEnabledProvider.notifier).set(value),
          ),
        ],
      ),
    );
  }
}
