import 'package:flutter/foundation.dart';

import 'service_checklist_item.dart';
import 'service_order_status.dart';
import 'service_order_type.dart';

/// Orden de servicio técnico (OLA 5.1): una visita del técnico a un cliente
/// para instalar, entregar, despachar o reparar. Reutiliza el rol chofer.
///
/// Modelo a mano (Dio-directo): el endpoint todavía no está en el cliente
/// generado. Al regenerar, pasa al cliente y se quita el Dio-directo.
@immutable
class ServiceOrder {
  const ServiceOrder({
    required this.id,
    required this.code,
    required this.type,
    required this.customerName,
    required this.address,
    required this.scheduledDate,
    required this.window,
    required this.status,
    this.customerId,
    this.originKind,
    this.originReference,
    this.technicianId,
    this.photoUrls = const [],
    this.checklist = const [],
  });

  factory ServiceOrder.fromJson(Map<String, Object?> json) {
    final rawPhotos = json['photo_urls'];
    final rawChecklist = json['checklist'];
    return ServiceOrder(
      id: (json['id'] as String?)?.trim() ?? '',
      code: (json['code'] as String?)?.trim() ?? '',
      type: ServiceOrderType.fromJson(json['type']),
      customerName: (json['customer_name'] as String?)?.trim() ?? '',
      customerId: _str(json['customer_id']),
      address: (json['address'] as String?)?.trim() ?? '',
      originKind: _str(json['origin_kind']),
      originReference: _str(json['origin_reference']),
      technicianId: _str(json['technician_id']),
      scheduledDate: (json['scheduled_date'] as String?)?.trim() ?? '',
      window: (json['window'] as String?)?.trim() ?? '',
      status: ServiceOrderStatus.fromJson(json['status']),
      photoUrls: rawPhotos is List
          ? [
              for (final url in rawPhotos)
                if (url is String && url.trim().isNotEmpty) url.trim(),
            ]
          : const [],
      checklist: rawChecklist is List
          ? [
              for (final item in rawChecklist)
                if (item is Map)
                  ServiceChecklistItem.fromJson(item.cast<String, Object?>()),
            ]
          : const [],
    );
  }

  final String id;
  final String code;
  final ServiceOrderType type;
  final String customerName;
  final String? customerId;
  final String address;
  final String? originKind;
  final String? originReference;
  final String? technicianId;

  /// Fecha agendada (string `YYYY-MM-DD` tal como la manda el backend).
  final String scheduledDate;

  /// Franja horaria de la visita (texto libre, p. ej. "09:00-12:00").
  final String window;

  final ServiceOrderStatus status;
  final List<String> photoUrls;
  final List<ServiceChecklistItem> checklist;

  /// Se puede marcar "en sitio" (todavía está programada).
  bool get canMarkOnSite => status == ServiceOrderStatus.scheduled;

  /// Se puede resolver (el técnico ya llegó).
  bool get canResolve => status == ServiceOrderStatus.onSite;

  /// Terminó su ciclo (no admite más acciones).
  bool get isClosed =>
      status == ServiceOrderStatus.resolved ||
      status == ServiceOrderStatus.cancelled;

  static String? _str(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
