import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/models/network_printer.dart';
import '../../../core/api/models/network_printer_language.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/status_pill.dart';
import '../data/datasources/node_printers_data_source.dart';

/// Impresoras de la sede: lista informativa de las impresoras de red que el
/// backend tiene registradas para el usuario (su nodo/rol). Deja VER qué hay
/// disponible (nombre, modelo, host:port, lenguaje, sede); no reemplaza al
/// asistente de impresora ni al flujo de impresión de `core/printing`.
class PrintersScreen extends ConsumerWidget {
  const PrintersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(nodePrintersProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Impresoras de la sede')),
      body: ResponsiveBody(
        child: AsyncValueView<List<NetworkPrinter>>(
          value: value,
          onRetry: () => ref.invalidate(nodePrintersProvider),
          data: (printers) {
            if (printers.isEmpty) {
              return const EmptyState(
                icon: AppIcon.printing,
                title: 'Sin impresoras',
                message:
                    'Tu sede todavía no tiene impresoras de red registradas. '
                    'El administrador las configura desde el panel.',
              );
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final printer in printers)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: PrinterCard(printer: printer),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Tarjeta de una impresora: nombre, modelo, host:port, lenguaje (ZPL/otro) y
/// sede/ubicación.
class PrinterCard extends StatelessWidget {
  const PrinterCard({super.key, required this.printer});

  final NetworkPrinter printer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final isZpl = printer.language == NetworkPrinterLanguage.zpl;
    final place = [
      printer.nodeName,
      printer.location,
    ].whereType<String>().where((s) => s.trim().isNotEmpty).join(' · ');
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AnimatedAppIcon(AppIcon.printing, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  printer.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              StatusPill(
                isZpl ? 'ZPL' : 'Otro',
                tone: isZpl ? PillTone.info : PillTone.neutral,
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (printer.model != null && printer.model!.trim().isNotEmpty)
            Text(printer.model!, style: muted),
          Text('${printer.host}:${printer.port}', style: muted),
          if (place.isNotEmpty) Text(place, style: muted),
        ],
      ),
    );
  }
}
