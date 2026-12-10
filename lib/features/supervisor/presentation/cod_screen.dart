import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/section_card.dart';
import '../domain/usecases/set_cod.dart';

/// Moneda por defecto del cobro contra entrega (Bolivianos).
const String kDefaultCodCurrency = 'BOB';

/// Datos opcionales para prellenar el formulario (el cobro vigente del envío),
/// pasados por `extra` desde la ficha del envío.
class CodArgs {
  const CodArgs({this.amountCents, this.currency});

  final int? amountCents;
  final String? currency;
}

/// Cobro contra entrega (COD): fijar o quitar el monto a cobrar al entregar.
/// El monto se ingresa en bolivianos y se envía en centavos. Dejar el monto
/// vacío o en 0 quita el cobro. Acción de oficina (en línea).
class SupervisorCodScreen extends ConsumerStatefulWidget {
  const SupervisorCodScreen({
    super.key,
    required this.shipmentId,
    this.initialAmountCents,
    this.initialCurrency,
  });

  final String shipmentId;
  final int? initialAmountCents;
  final String? initialCurrency;

  @override
  ConsumerState<SupervisorCodScreen> createState() =>
      _SupervisorCodScreenState();
}

class _SupervisorCodScreenState extends ConsumerState<SupervisorCodScreen> {
  late final TextEditingController _amount = TextEditingController(
    text: _initialAmountText(),
  );
  late final TextEditingController _currency = TextEditingController(
    text: (widget.initialCurrency ?? kDefaultCodCurrency).toUpperCase(),
  );
  bool _saving = false;

  String _initialAmountText() {
    final cents = widget.initialAmountCents;
    if (cents == null || cents == 0) return '';
    return (cents / 100).toStringAsFixed(2);
  }

  @override
  void dispose() {
    _amount.dispose();
    _currency.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final rawAmount = _amount.text.trim().replaceAll(',', '.');
    int? amountCents;
    if (rawAmount.isNotEmpty) {
      final bs = double.tryParse(rawAmount);
      if (bs == null || bs < 0) {
        showErrorSnack(
          context,
          'El monto debe ser un número de 0 o más.',
          bottomClearance: kBottomActionClearance,
        );
        return;
      }
      amountCents = (bs * 100).round();
    }
    final currency = _currency.text.trim().toUpperCase();
    if (amountCents != null && amountCents > 0 && currency.length != 3) {
      showErrorSnack(
        context,
        'La moneda debe tener 3 letras (por ejemplo BOB).',
        bottomClearance: kBottomActionClearance,
      );
      return;
    }
    final clears = amountCents == null || amountCents == 0;
    final successMessage = clears
        ? 'Se quitó el cobro contra entrega.'
        : 'Cobro contra entrega: '
              '$currency ${(amountCents / 100).toStringAsFixed(2)}.';
    setState(() => _saving = true);
    try {
      await ref.read(setCodProvider)(
        shipmentId: widget.shipmentId,
        codAmountCents: amountCents,
        codCurrency: clears ? null : currency,
      );
      if (!mounted) return;
      showSuccessSnack(context, successMessage);
      context.pop();
    } on Object catch (error) {
      if (mounted) {
        showErrorSnack(context, error, bottomClearance: kBottomActionClearance);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Cobro contra entrega')),
      bottomNavigationBar: Material(
        elevation: 8,
        color: theme.colorScheme.surface,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: SizedBox(
              height: 56,
              child: FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: AnimatedAppIcon(
                  AppIcon.save,
                  state: _saving ? AppIconState.loading : AppIconState.idle,
                  excludeFromSemantics: true,
                ),
                label: const Text('Guardar cobro'),
              ),
            ),
          ),
        ),
      ),
      body: ResponsiveBody(
        maxWidth: AppBreakpoints.maxFormWidth,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SectionCard(
              title: 'Monto a cobrar al entregar',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _amount,
                    enabled: !_saving,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'Monto en Bs',
                      helperText: 'Dejar vacío o en 0 para quitar el cobro.',
                      prefixText: 'Bs ',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _currency,
                    enabled: !_saving,
                    maxLength: 3,
                    textCapitalization: TextCapitalization.characters,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'Moneda',
                      helperText: 'Código de 3 letras (por defecto BOB).',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
