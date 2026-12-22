import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/submit_feedback.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/primary_action_footer.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/status_pill.dart';
import '../data/service_order_data_source.dart';
import '../domain/service_checklist_item.dart';
import '../domain/service_order.dart';
import 'resolve_service_order_screen.dart';
import 'service_order_status_style.dart';

/// Detalle de una orden de servicio: datos de la visita, checklist y las
/// acciones del técnico (marcar que llegó y resolver con evidencia).
class ServiceOrderDetailScreen extends ConsumerStatefulWidget {
  const ServiceOrderDetailScreen({super.key, required this.serviceOrderId});

  final String serviceOrderId;

  @override
  ConsumerState<ServiceOrderDetailScreen> createState() =>
      _ServiceOrderDetailScreenState();
}

class _ServiceOrderDetailScreenState
    extends ConsumerState<ServiceOrderDetailScreen> {
  bool _busy = false;

  void _refresh() {
    ref.invalidate(serviceOrderProvider(widget.serviceOrderId));
    ref.invalidate(serviceOrdersProvider);
  }

  @override
  Widget build(BuildContext context) {
    final order = ref.watch(serviceOrderProvider(widget.serviceOrderId));
    final data = order.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Orden de servicio')),
      bottomNavigationBar: data == null ? null : _footerFor(data),
      body: ResponsiveBody(
        maxWidth: AppBreakpoints.maxFormWidth,
        child: AsyncValueView<ServiceOrder>(
          value: order,
          onRetry: _refresh,
          data: _Body.new,
        ),
      ),
    );
  }

  Widget? _footerFor(ServiceOrder order) {
    if (order.canMarkOnSite) {
      return PrimaryActionFooter(
        label: 'Marcar que llegué',
        icon: AppIcon.place,
        busy: _busy,
        onPressed: () => _markOnSite(order),
      );
    }
    if (order.canResolve) {
      return PrimaryActionFooter(
        label: 'Resolver',
        icon: AppIcon.success,
        busy: _busy,
        onPressed: () => _openResolve(order),
      );
    }
    return null;
  }

  Future<void> _markOnSite(ServiceOrder order) async {
    setState(() => _busy = true);
    try {
      final outcome = await ref
          .read(offlineQueueProvider)
          .submit(
            kind: 'markServiceOnSite',
            payload: <String, Object?>{
              '@serviceOrderId': order.id,
              'occurred_at': DateTime.now().toUtc().toIso8601String(),
            },
            label: 'En sitio · ${order.code}',
          );
      if (!mounted) return;
      showSubmitOutcome(
        context,
        outcome,
        bottomClearance: kBottomActionClearance,
      );
      if (outcome != SubmitOutcome.failed) _refresh();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openResolve(ServiceOrder order) async {
    final resolved = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => ResolveServiceOrderScreen(order: order),
      ),
    );
    if (resolved == true) _refresh();
  }
}

class _Body extends StatelessWidget {
  const _Body(this.order);

  final ServiceOrder order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.code.isEmpty ? order.type.label : order.code,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  StatusPill(
                    order.status.label,
                    tone: serviceStatusTone(order.status),
                    icon: serviceStatusIcon(order.status),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(order.type.label, style: muted),
              const SizedBox(height: 8),
              Text(
                order.customerName,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (order.address.isNotEmpty) Text(order.address),
              const SizedBox(height: 8),
              Text(serviceScheduleText(order), style: muted),
              if (order.originReference != null)
                Text('Referencia: ${order.originReference}', style: muted),
            ],
          ),
        ),
        if (order.checklist.isNotEmpty) ...[
          const SizedBox(height: 12),
          SectionCard(
            title: 'Checklist',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final item in order.checklist) _ChecklistRow(item: item),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Fila de checklist de solo lectura (en el detalle). La edición se hace al
/// resolver.
class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({required this.item});

  final ServiceChecklistItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedAppIcon(
            item.passed ? AppIcon.check : AppIcon.radioUnchecked,
            size: 18,
            color: item.passed
                ? theme.colorScheme.primary
                : theme.colorScheme.outline,
            excludeFromSemantics: true,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.label),
                if (item.note != null)
                  Text(
                    item.note!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
