import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/section_card.dart';
import '../domain/service_level.dart';
import '../domain/usecases/set_service_level.dart';

/// Datos opcionales para prellenar el formulario (el valor vigente del envío),
/// pasados por `extra` desde la ficha del envío.
class ServiceLevelArgs {
  const ServiceLevelArgs({this.level, this.slaMinutes});

  final ServiceLevel? level;
  final int? slaMinutes;
}

/// Cambiar el nivel de servicio de un envío: formulario a pantalla completa con
/// un selector del nivel y los minutos de SLA opcionales. Acción de oficina (en
/// línea). Para supervisor / administrador / planificador.
class SupervisorServiceLevelScreen extends ConsumerStatefulWidget {
  const SupervisorServiceLevelScreen({
    super.key,
    required this.shipmentId,
    this.initialLevel,
    this.initialSlaMinutes,
  });

  final String shipmentId;
  final ServiceLevel? initialLevel;
  final int? initialSlaMinutes;

  @override
  ConsumerState<SupervisorServiceLevelScreen> createState() =>
      _SupervisorServiceLevelScreenState();
}

class _SupervisorServiceLevelScreenState
    extends ConsumerState<SupervisorServiceLevelScreen> {
  late ServiceLevel _level = widget.initialLevel ?? ServiceLevel.standard;
  late final TextEditingController _sla = TextEditingController(
    text: widget.initialSlaMinutes?.toString() ?? '',
  );
  bool _saving = false;

  @override
  void dispose() {
    _sla.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final raw = _sla.text.trim();
    int? slaMinutes;
    if (raw.isNotEmpty) {
      final parsed = int.tryParse(raw);
      if (parsed == null || parsed < 0) {
        showErrorSnack(
          context,
          'El SLA en minutos debe ser un número de 0 o más.',
          bottomClearance: kBottomActionClearance,
        );
        return;
      }
      slaMinutes = parsed;
    }
    setState(() => _saving = true);
    try {
      final result = await ref.read(setServiceLevelProvider)(
        shipmentId: widget.shipmentId,
        serviceLevel: _level,
        slaMinutes: slaMinutes,
      );
      if (!mounted) return;
      showSuccessSnack(
        context,
        'Nivel de servicio: ${result.serviceLevel.label}.',
      );
      context.pop(result);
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
      appBar: AppBar(title: const Text('Nivel de servicio')),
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
                label: const Text('Guardar nivel'),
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
              title: 'Nivel comprometido',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<ServiceLevel>(
                    value: _level,
                    decoration: const InputDecoration(
                      labelText: 'Nivel de servicio',
                    ),
                    items: [
                      for (final level in ServiceLevel.values)
                        DropdownMenuItem(
                          value: level,
                          child: Text(level.label),
                        ),
                    ],
                    onChanged: _saving
                        ? null
                        : (value) {
                            if (value != null) setState(() => _level = value);
                          },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _sla,
                    enabled: !_saving,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'SLA en minutos (opcional)',
                      helperText: 'Dejar vacío si no aplica.',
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
