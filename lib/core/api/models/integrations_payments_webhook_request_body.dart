// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'event.dart';

part 'integrations_payments_webhook_request_body.g.dart';

@JsonSerializable()
class IntegrationsPaymentsWebhookRequestBody {
  const IntegrationsPaymentsWebhookRequestBody({
    this.event,
    this.paymentId,
    this.orderId,
    this.gatewayRef,
    this.reason,
  });

  factory IntegrationsPaymentsWebhookRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$IntegrationsPaymentsWebhookRequestBodyFromJson(json);

  /// Desenlace del cobro. Por defecto captured.
  final Event? event;

  /// Id del pago (alternativo a order_id).
  @JsonKey(name: 'payment_id')
  final String? paymentId;

  /// Id de la orden (alternativo a payment_id).
  @JsonKey(name: 'order_id')
  final String? orderId;

  /// Referencia del cobro en el proveedor (requerido si event=captured).
  @JsonKey(name: 'gateway_ref')
  final String? gatewayRef;

  /// Motivo del fallo (requerido si event=failed).
  final String? reason;

  Map<String, Object?> toJson() =>
      _$IntegrationsPaymentsWebhookRequestBodyToJson(this);
}
