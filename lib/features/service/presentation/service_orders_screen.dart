import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icons.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/status_pill.dart';
import '../data/service_order_data_source.dart';
import '../domain/service_order.dart';
import 'service_order_status_style.dart';

/// Agenda del técnico: sus órdenes de servicio (OLA 5.1), para instalar,
/// entregar, despachar o reparar en el domicilio del cliente. Toca una para ver
/// el detalle, marcar que llegó y resolverla con evidencia.
class ServiceOrdersScreen extends ConsumerWidget {
  const ServiceOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(serviceOrdersProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Órdenes de servicio')),
      body: ResponsiveBody(
        child: RefreshIndicator(
          onRefresh: () async => ref.invalidate(serviceOrdersProvider),
          child: AsyncValueView<List<ServiceOrder>>(
            value: orders,
            onRetry: () => ref.invalidate(serviceOrdersProvider),
            data: (list) {
              if (list.isEmpty) {
                return ListView(
                  children: const [
                    EmptyState(
                      icon: AppIcon.build,
                      title: 'Sin órdenes de servicio',
                      message: 'No tenés visitas técnicas asignadas por ahora.',
                    ),
                  ],
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ServiceOrderCard(order: list[i]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ServiceOrderCard extends StatelessWidget {
  const _ServiceOrderCard({required this.order});

  final ServiceOrder order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return SectionCard(
      onTap: () => context.push('/service/orders/${order.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  order.code.isEmpty ? order.type.label : order.code,
                  style: theme.textTheme.titleMedium?.copyWith(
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
          Text(order.customerName),
          if (order.address.isNotEmpty) Text(order.address, style: muted),
          const SizedBox(height: 4),
          Text(serviceScheduleText(order), style: muted),
        ],
      ),
    );
  }
}
