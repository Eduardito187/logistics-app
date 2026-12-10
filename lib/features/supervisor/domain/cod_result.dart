/// Resultado de fijar el cobro contra entrega (COD) de un envío
/// (`PUT /app/shipments/{shipment}/cod`).
class CodResult {
  const CodResult({
    required this.shipmentId,
    this.codAmountCents,
    this.codCurrency,
  });

  factory CodResult.fromJson(Map<String, Object?> json) => CodResult(
    shipmentId: json['shipment_id'] as String? ?? '',
    codAmountCents: (json['cod_amount_cents'] as num?)?.toInt(),
    codCurrency: json['cod_currency'] as String?,
  );

  final String shipmentId;

  /// Monto a cobrar en centavos; `null` o `0` significa sin cobro.
  final int? codAmountCents;
  final String? codCurrency;

  /// `true` cuando no hay nada que cobrar (sin monto o monto cero).
  bool get isCleared => codAmountCents == null || codAmountCents == 0;
}
