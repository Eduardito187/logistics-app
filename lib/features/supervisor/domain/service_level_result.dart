import 'service_level.dart';

/// Resultado de fijar el nivel de servicio de un envío
/// (`PUT /app/shipments/{shipment}/service-level`).
class ServiceLevelResult {
  const ServiceLevelResult({
    required this.shipmentId,
    required this.serviceLevel,
    this.slaMinutes,
  });

  factory ServiceLevelResult.fromJson(Map<String, Object?> json) =>
      ServiceLevelResult(
        shipmentId: json['shipment_id'] as String? ?? '',
        serviceLevel: ServiceLevel.fromApi(json['service_level'] as String?),
        slaMinutes: (json['sla_minutes'] as num?)?.toInt(),
      );

  final String shipmentId;
  final ServiceLevel serviceLevel;

  /// Minutos de SLA comprometidos; `null` si no se fijó.
  final int? slaMinutes;
}
