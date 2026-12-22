// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'reschedule_shipments_request_preset.dart';
import 'scope.dart';

part 'reschedule_shipments_request.g.dart';

@JsonSerializable()
class RescheduleShipmentsRequest {
  const RescheduleShipmentsRequest({
    required this.scope,
    this.notifyCustomer = false,
    this.newDate,
    this.windowStart,
    this.windowEnd,
    this.shiftId,
    this.preset,
    this.municipalityId,
    this.reason,
  });

  factory RescheduleShipmentsRequest.fromJson(Map<String, Object?> json) =>
      _$RescheduleShipmentsRequestFromJson(json);

  /// EXACTAMENTE uno de shipment_ids, vehicle_id o city. `route_date` acota vehicle_id / city al día comprometido actual.
  final Scope scope;

  /// Requerido salvo que preset lo derive
  @JsonKey(name: 'new_date')
  final DateTime? newDate;

  /// Requerido salvo shift_id o preset
  @JsonKey(name: 'window_start')
  final String? windowStart;
  @JsonKey(name: 'window_end')
  final String? windowEnd;

  /// Turno de entrega del municipio (catalogo de capacidad)
  @JsonKey(name: 'shift_id')
  final String? shiftId;
  final RescheduleShipmentsRequestPreset? preset;

  /// Municipio para resolver turnos/presets
  @JsonKey(name: 'municipality_id')
  final String? municipalityId;
  final String? reason;

  /// Avisar al cliente de cada pedido reprogramado
  @JsonKey(name: 'notify_customer')
  final bool notifyCustomer;

  Map<String, Object?> toJson() => _$RescheduleShipmentsRequestToJson(this);
}
