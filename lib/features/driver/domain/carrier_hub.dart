/// Hub de un transportista tercerizado donde el camión puede dejar un pedido
/// para que ese transportista haga la entrega final (carrier handoff).
///
/// Lo devuelve `GET /app/deliveries/{shipmentId}/carrier-hubs`. Modelo escrito a
/// mano porque el contrato todavía no está en el cliente generado (entra con el
/// próximo regen; derivado al backend). Solo tiene los campos que la pantalla
/// necesita para que el chofer elija el hub sin tipear el UUID a mano.
class CarrierHub {
  const CarrierHub({
    required this.nodeId,
    required this.name,
    this.nodeCode,
    this.city,
    this.carrierId,
    this.carrierName,
  });

  /// `carrier_hub_node_id` que se manda al registrar el handoff.
  final String nodeId;

  /// Nombre del hub para mostrar.
  final String name;

  /// Código corto del nodo (para distinguir dos hubs del mismo nombre).
  final String? nodeCode;

  /// Ciudad del hub, si el backend la manda.
  final String? city;

  /// Transportista dueño del hub (`carrier_id`), si se conoce.
  final String? carrierId;

  /// Nombre del transportista, si se conoce.
  final String? carrierName;

  factory CarrierHub.fromJson(Map<String, Object?> json) {
    final nodeId = json['node_id'];
    final name = json['name'];
    return CarrierHub(
      nodeId: nodeId is String ? nodeId : '',
      name: name is String && name.trim().isNotEmpty
          ? name
          : (json['node_code'] is String ? json['node_code'] as String : 'Hub'),
      nodeCode: json['node_code'] is String
          ? json['node_code'] as String
          : null,
      city: json['city'] is String ? json['city'] as String : null,
      carrierId: json['carrier_id'] is String
          ? json['carrier_id'] as String
          : null,
      carrierName: json['carrier_name'] is String
          ? json['carrier_name'] as String
          : null,
    );
  }
}
