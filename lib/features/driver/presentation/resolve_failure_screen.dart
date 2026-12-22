import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/export.dart';
import '../../../core/catalog/failure_reason_option.dart';
import '../../../core/catalog/failure_reasons_repository.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/submit_feedback.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/primary_action_footer.dart';
import '../../../core/widgets/section_card.dart';
import 'controllers/driver_controllers.dart';
import 'driver_common.dart';

/// Resolución de una NO-ENTREGA (tras una entrega fallida): qué hacer con el
/// pedido. Tres opciones grandes y claras; "Reprogramar" revela la fecha.
enum FailureResolution {
  reschedule(
    'RESCHEDULED',
    'Reprogramar',
    'Entregar otro día (elegí la fecha)',
  ),
  retryToday('RETRY_TODAY', 'Reintentar hoy', 'Volver a intentar en esta ruta'),
  returnToWarehouse(
    'RETURN_TO_WAREHOUSE',
    'Devolver a depósito',
    'El pedido vuelve al centro de distribución',
  );

  const FailureResolution(this.code, this.label, this.hint);

  final String code;
  final String label;
  final String hint;
}

/// Pantalla para resolver una no-entrega. Offline-first: el registro se encola.
class ResolveFailureScreen extends ConsumerStatefulWidget {
  const ResolveFailureScreen({super.key, required this.stop});

  final DriverRouteStop stop;

  @override
  ConsumerState<ResolveFailureScreen> createState() =>
      _ResolveFailureScreenState();
}

class _ResolveFailureScreenState extends ConsumerState<ResolveFailureScreen> {
  FailureResolution? _selected;
  DateTime? _targetDate;
  bool _busy = false;

  /// Motivo de la no-entrega de esta parada (según el estado de la entrega),
  /// cruzado con el catálogo de motivos. Sirve para saber qué resoluciones
  /// permite el backend y cuál viene preseleccionada.
  FailureReasonOption? _reasonFor(
    List<FailureReasonOption> catalog,
    String? reasonCode,
  ) {
    if (reasonCode == null || reasonCode.isEmpty) return null;
    for (final option in catalog) {
      if (option.code == reasonCode) return option;
    }
    return null;
  }

  /// Resoluciones que se le ofrecen al chofer para [reason]. Lista vacía de
  /// `allowed_resolutions` (o motivo desconocido) = todas. Si el backend manda
  /// solo códigos que la app no conoce, igual se muestran todas (nunca vacío).
  List<FailureResolution> _allowedFor(FailureReasonOption? reason) {
    final codes = reason?.allowedResolutions ?? const <String>[];
    if (codes.isEmpty) return FailureResolution.values;
    final filtered = [
      for (final r in FailureResolution.values)
        if (codes.contains(r.code)) r,
    ];
    return filtered.isEmpty ? FailureResolution.values : filtered;
  }

  /// Resolución preseleccionada por el backend para [reason], si está entre las
  /// permitidas.
  FailureResolution? _defaultFor(
    FailureReasonOption? reason,
    List<FailureResolution> allowed,
  ) {
    final code = reason?.defaultResolution;
    if (code == null) return null;
    for (final r in allowed) {
      if (r.code == code) return r;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // El motivo viaja en el estado de la entrega; el catálogo trae qué
    // resoluciones permite y cuál preseleccionar. Si algo no cargó todavía, se
    // muestran todas las resoluciones (degradación segura, nunca pantalla rota).
    final catalog =
        ref.watch(activeFailureReasonsProvider).value ??
        const <FailureReasonOption>[];
    // `failureReason` ahora es el CÓDIGO (string) del catálogo configurable, no
    // un enum generado (el backend lo hizo string al volver los motivos
    // configurables por admin).
    final reasonCode = ref
        .watch(deliveryStateProvider(widget.stop.shipmentId))
        .value
        ?.failureReason;
    final reason = _reasonFor(catalog, reasonCode);
    final options = _allowedFor(reason);
    // Preselección del backend salvo que el chofer ya haya elegido.
    final selected = _selected ?? _defaultFor(reason, options);

    final needsDate = selected == FailureResolution.reschedule;
    // Qué falta para registrar, en lenguaje simple. El botón NUNCA queda gris y
    // mudo: si falta algo, al tocarlo se avisa qué (lo maneja PrimaryActionFooter).
    final missing = <String>[
      if (selected == null) 'elegí qué hacer con el pedido',
      if (needsDate && _targetDate == null) 'elegí la nueva fecha',
    ];
    final missingText = missing.isEmpty
        ? null
        : 'Falta: ${missing.join(' y ')}.';

    return Scaffold(
      appBar: AppBar(title: const Text('Resolver no-entrega')),
      bottomNavigationBar: PrimaryActionFooter(
        label: 'Registrar resolución',
        icon: AppIcon.success,
        busy: _busy,
        missingText: missingText,
        onPressed: () => _register(selected),
      ),
      body: ResponsiveBody(
        maxWidth: AppBreakpoints.maxFormWidth,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SectionCard(
              title: '¿Qué hacemos con el pedido?',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final option in options)
                    RadioListTile<FailureResolution>(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        option.label,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(option.hint),
                      value: option,
                      groupValue: selected,
                      onChanged: _busy
                          ? null
                          : (value) => setState(() => _selected = value),
                    ),
                ],
              ),
            ),
            if (needsDate) ...[
              const SizedBox(height: 16),
              SectionCard(
                title: 'Nueva fecha de entrega',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _targetDate == null
                          ? 'Elegí el día para reprogramar.'
                          : 'Reprogramada para ${formatDate(_targetDate!)}',
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _busy ? null : _pickDate,
                      icon: const AnimatedAppIcon(AppIcon.myDay),
                      label: Text(
                        _targetDate == null ? 'Elegir fecha' : 'Cambiar fecha',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? today.add(const Duration(days: 1)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 60)),
    );
    if (picked != null && mounted) setState(() => _targetDate = picked);
  }

  Future<void> _register(FailureResolution? resolution) async {
    if (resolution == null) return;
    if (resolution == FailureResolution.reschedule && _targetDate == null) {
      showInfoSnack(
        context,
        'Elegí la fecha para reprogramar.',
        bottomClearance: kBottomActionClearance,
      );
      return;
    }
    setState(() => _busy = true);
    try {
      final outcome = await ref
          .read(offlineQueueProvider)
          .submit(
            kind: 'resolveDeliveryFailure',
            payload: <String, Object?>{
              '@shipmentId': widget.stop.shipmentId,
              'resolution': resolution.code,
              // Fecha de CALENDARIO (Y-m-d); requerida solo al reprogramar.
              if (resolution == FailureResolution.reschedule)
                'target_date': formatDate(_targetDate!),
            },
            label: 'Resolución · ${resolution.label}',
          );
      if (!mounted) return;
      showSubmitOutcome(
        context,
        outcome,
        bottomClearance: kBottomActionClearance,
      );
      if (outcome != SubmitOutcome.failed) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
