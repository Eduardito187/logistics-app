import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/icons.dart';
import '../controllers/kpis_controllers.dart';
import '../supervisor_labels.dart';

/// Barra superior del tablero de KPIs: muestra el día y permite cambiarlo.
class KpisDateBar extends ConsumerWidget {
  const KpisDateBar({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 8,
        children: [
          Text(
            'KPIs de ${formatDay(date)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size(48, 56)),
            icon: const AnimatedAppIcon(
              AppIcon.myDay,
              excludeFromSemantics: true,
            ),
            label: const Text('Cambiar fecha'),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: date,
                firstDate: DateTime(2024),
                lastDate: DateTime(2100),
                helpText: 'Día de los KPIs',
              );
              if (picked != null) {
                ref.read(kpisDateProvider.notifier).select(picked);
              }
            },
          ),
        ],
      ),
    );
  }
}
