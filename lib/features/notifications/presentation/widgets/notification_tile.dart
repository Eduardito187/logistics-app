import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/api/models/notification_view.dart';
import '../../../../core/icons/icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/text/relative_time.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/status_pill.dart';
import '../../domain/notification_labels.dart';

/// Fila de la bandeja: tipo de mensaje, envío de referencia y estado. Abre el
/// detalle de la notificación al tocarla.
///
/// Los sin leer ([NotificationView.readAt] null) se destacan con un punto de
/// marca y el título en negrita; los ya leídos van atenuados. La fecha va en
/// lenguaje llano ("hace 2 h") arriba a la derecha.
class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.notification});

  final NotificationView notification;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Nunca el uuid del envío: con referencia externa (código/pedido) se
    // muestra "Envío <código>"; sin ella, solo "Envío" (no "Envío Envío").
    final external = notification.shipmentExternalId;
    final reference = external != null ? 'Envío $external' : 'Envío';
    final unread = notification.readAt == null;
    final createdAt = notification.createdAt;

    return SectionCard(
      onTap: () => context.push('/notifications/${notification.id}'),
      child: Row(
        children: [
          // Punto de no leído: marca a la izquierda, se reserva el ancho igual
          // cuando ya se leyó para que los títulos queden alineados.
          Padding(
            padding: const EdgeInsets.only(right: 10, top: 6),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: unread ? AppColors.brand : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification.messageType.label,
                        style: theme.textTheme.titleMedium?.copyWith(
                          // Sin leer: negrita plena; leído: peso normal y un
                          // punto menos de énfasis (atenuado).
                          fontWeight: unread
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: unread
                              ? null
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (createdAt != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        relativeTimeEs(createdAt),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  reference,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 10),
                StatusPill(
                  notification.status.label,
                  tone: notification.status.tone,
                ),
              ],
            ),
          ),
          AnimatedAppIcon(
            AppIcon.chevronRight,
            color: theme.colorScheme.outline,
          ),
        ],
      ),
    );
  }
}
