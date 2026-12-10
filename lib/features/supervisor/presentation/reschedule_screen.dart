import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/models/reschedule_shipments_request.dart';
import '../../../core/api/models/reschedule_shipments_result.dart';
import '../../../core/api/models/scope.dart';
import '../../../core/api/models/shipments2.dart';
import '../../../core/api/models/skipped.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/text/order_reference.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/status_pill.dart';
import '../domain/usecases/apply_reschedule.dart';
import '../domain/usecases/preview_reschedule.dart';
import 'controllers/trip_vehicle_picker.dart';
import 'supervisor_labels.dart';

/// Alcance de la reprogramación: exactamente uno de los tres.
enum _ScopeKind { shipments, vehicle, city }

/// Departamentos de Bolivia (slug del backend → nombre para la UI).
const List<({String slug, String name})> _departments = [
  (slug: 'la_paz', name: 'La Paz'),
  (slug: 'santa_cruz', name: 'Santa Cruz'),
  (slug: 'cochabamba', name: 'Cochabamba'),
  (slug: 'oruro', name: 'Oruro'),
  (slug: 'potosi', name: 'Potosí'),
  (slug: 'chuquisaca', name: 'Chuquisaca'),
  (slug: 'tarija', name: 'Tarija'),
  (slug: 'beni', name: 'Beni'),
  (slug: 'pando', name: 'Pando'),
];

/// Datos opcionales para prellenar el alcance por pedidos puntuales, pasados por
/// `extra` desde una selección de envíos.
class RescheduleArgs {
  const RescheduleArgs({this.shipmentIds = const []});

  final List<String> shipmentIds;
}

/// Reprogramar envíos en dos pasos: primero una **vista previa** (no cambia
/// nada) que muestra a qué envíos alcanza y cuáles se omiten, y luego el botón
/// **Aplicar**. El alcance es un camión, una ciudad o pedidos puntuales.
/// Acción de oficina (en línea) para supervisor (solo vista previa),
/// planificador y administrador.
class SupervisorRescheduleScreen extends ConsumerStatefulWidget {
  const SupervisorRescheduleScreen({super.key, this.shipmentIds = const []});

  final List<String> shipmentIds;

  @override
  ConsumerState<SupervisorRescheduleScreen> createState() =>
      _SupervisorRescheduleScreenState();
}

class _SupervisorRescheduleScreenState
    extends ConsumerState<SupervisorRescheduleScreen> {
  late _ScopeKind _scope = widget.shipmentIds.isNotEmpty
      ? _ScopeKind.shipments
      : _ScopeKind.city;

  TripVehicle? _vehicle;
  String? _citySlug;
  DateTime? _routeDate;

  DateTime? _newDate;
  TimeOfDay _windowStart = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _windowEnd = const TimeOfDay(hour: 12, minute: 0);
  final TextEditingController _reason = TextEditingController();
  bool _notifyCustomer = false;

  RescheduleShipmentsResult? _previewResult;
  bool _busy = false;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  /// Cualquier cambio en el alcance o la fecha invalida la vista previa: hay que
  /// volver a pedirla antes de aplicar (nunca se aplica sobre datos viejos).
  void _invalidatePreview() {
    if (_previewResult != null) setState(() => _previewResult = null);
  }

  String _hhmm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  /// Arma el cuerpo con el alcance elegido, o `null` con un aviso si falta algo.
  RescheduleShipmentsRequest? _buildRequest() {
    final Scope scope;
    switch (_scope) {
      case _ScopeKind.shipments:
        if (widget.shipmentIds.isEmpty) {
          _warn('No hay pedidos seleccionados para reprogramar.');
          return null;
        }
        scope = Scope(shipmentIds: widget.shipmentIds, routeDate: _routeDate);
      case _ScopeKind.vehicle:
        final vehicle = _vehicle;
        if (vehicle == null) {
          _warn('Elegí un camión.');
          return null;
        }
        scope = Scope(vehicleId: vehicle.id, routeDate: _routeDate);
      case _ScopeKind.city:
        final city = _citySlug;
        if (city == null) {
          _warn('Elegí una ciudad.');
          return null;
        }
        scope = Scope(city: city, routeDate: _routeDate);
    }
    final newDate = _newDate;
    if (newDate == null) {
      _warn('Elegí la nueva fecha de entrega.');
      return null;
    }
    final reason = _reason.text.trim();
    return RescheduleShipmentsRequest(
      scope: scope,
      newDate: newDate,
      windowStart: _hhmm(_windowStart),
      windowEnd: _hhmm(_windowEnd),
      reason: reason.isEmpty ? null : reason,
      notifyCustomer: _notifyCustomer,
    );
  }

  void _warn(String message) =>
      showErrorSnack(context, message, bottomClearance: kBottomActionClearance);

  Future<void> _preview() async {
    final request = _buildRequest();
    if (request == null) return;
    setState(() => _busy = true);
    try {
      final result = await ref.read(previewRescheduleProvider)(request);
      if (!mounted) return;
      setState(() => _previewResult = result);
    } on Object catch (error) {
      if (mounted) {
        showErrorSnack(context, error, bottomClearance: kBottomActionClearance);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _apply() async {
    final request = _buildRequest();
    if (request == null) return;
    setState(() => _busy = true);
    try {
      final result = await ref.read(applyRescheduleProvider)(request);
      if (!mounted) return;
      final count = result.count ?? 0;
      showSuccessSnack(
        context,
        count == 1
            ? 'Se reprogramó 1 pedido.'
            : 'Se reprogramaron $count pedidos.',
      );
      setState(() => _previewResult = result);
    } on Object catch (error) {
      if (mounted) {
        showErrorSnack(context, error, bottomClearance: kBottomActionClearance);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pickVehicle() async {
    final picked = await ref.read(tripVehiclePickerProvider)(context);
    if (picked == null || !mounted) return;
    setState(() => _vehicle = picked);
    _invalidatePreview();
  }

  Future<void> _pickDate({
    required DateTime? current,
    required ValueChanged<DateTime?> onPicked,
  }) async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(today.year, today.month, today.day),
      firstDate: DateTime(today.year - 1),
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    onPicked(DateTime(picked.year, picked.month, picked.day));
  }

  Future<void> _pickTime(TimeOfDay current, ValueChanged<TimeOfDay> set) async {
    final picked = await showTimePicker(context: context, initialTime: current);
    if (picked == null || !mounted) return;
    set(picked);
    _invalidatePreview();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final preview = _previewResult;
    final hasPreview = preview != null;
    final affected = preview?.count ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Reprogramar envíos')),
      bottomNavigationBar: Material(
        elevation: 8,
        color: theme.colorScheme.surface,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: SizedBox(
              height: 56,
              child: hasPreview
                  ? FilledButton.icon(
                      onPressed: _busy || affected == 0 ? null : _apply,
                      icon: AnimatedAppIcon(
                        AppIcon.myDay,
                        state: _busy ? AppIconState.loading : AppIconState.idle,
                        excludeFromSemantics: true,
                      ),
                      label: Text(
                        affected == 0
                            ? 'Nada para aplicar'
                            : 'Aplicar a $affected '
                                  '${affected == 1 ? 'pedido' : 'pedidos'}',
                      ),
                    )
                  : FilledButton.icon(
                      onPressed: _busy ? null : _preview,
                      icon: AnimatedAppIcon(
                        AppIcon.visibility,
                        state: _busy ? AppIconState.loading : AppIconState.idle,
                        excludeFromSemantics: true,
                      ),
                      label: const Text('Ver vista previa'),
                    ),
            ),
          ),
        ),
      ),
      body: ResponsiveBody(
        maxWidth: AppBreakpoints.maxContentWidth,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _scopeCard(theme),
            const SizedBox(height: 16),
            _whenCard(theme),
            if (hasPreview) ...[
              const SizedBox(height: 16),
              _previewCard(theme, preview),
            ],
          ],
        ),
      ),
    );
  }

  Widget _scopeCard(ThemeData theme) {
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return SectionCard(
      title: '1. Qué reprogramar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<_ScopeKind>(
            value: _scope,
            // isExpanded: el ítem ocupa el ancho del campo y se corta con
            // elipsis (sin esto desborda en teléfono chico con letra grande).
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Alcance'),
            items: [
              if (widget.shipmentIds.isNotEmpty)
                const DropdownMenuItem(
                  value: _ScopeKind.shipments,
                  child: Text('Pedidos seleccionados'),
                ),
              const DropdownMenuItem(
                value: _ScopeKind.vehicle,
                child: Text('Un camión'),
              ),
              const DropdownMenuItem(
                value: _ScopeKind.city,
                child: Text('Una ciudad'),
              ),
            ],
            onChanged: _busy
                ? null
                : (value) {
                    if (value == null) return;
                    setState(() => _scope = value);
                    _invalidatePreview();
                  },
          ),
          const SizedBox(height: 12),
          if (_scope == _ScopeKind.shipments)
            Text(
              widget.shipmentIds.length == 1
                  ? '1 pedido seleccionado.'
                  : '${widget.shipmentIds.length} pedidos seleccionados.',
              style: muted,
            )
          else if (_scope == _ScopeKind.vehicle)
            OutlinedButton.icon(
              onPressed: _busy ? null : _pickVehicle,
              icon: const AnimatedAppIcon(
                AppIcon.deliver,
                excludeFromSemantics: true,
              ),
              label: Text(
                _vehicle == null
                    ? 'Elegir camión'
                    : 'Camión ${_vehicle!.plate} · Cambiar',
              ),
            )
          else
            DropdownButtonFormField<String>(
              value: _citySlug,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Ciudad'),
              items: [
                for (final dept in _departments)
                  DropdownMenuItem(value: dept.slug, child: Text(dept.name)),
              ],
              onChanged: _busy
                  ? null
                  : (value) {
                      setState(() => _citySlug = value);
                      _invalidatePreview();
                    },
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy
                ? null
                : () => _pickDate(
                    current: _routeDate,
                    onPicked: (date) {
                      setState(() => _routeDate = date);
                      _invalidatePreview();
                    },
                  ),
            icon: const AnimatedAppIcon(
              AppIcon.myDay,
              excludeFromSemantics: true,
            ),
            label: Text(
              _routeDate == null
                  ? 'Día de ruta actual (opcional)'
                  : 'Ruta del ${formatDay(_routeDate!)}',
            ),
          ),
          if (_routeDate != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _busy
                    ? null
                    : () {
                        setState(() => _routeDate = null);
                        _invalidatePreview();
                      },
                child: const Text('Quitar el día'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _whenCard(ThemeData theme) {
    return SectionCard(
      title: '2. Nueva fecha y horario',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OutlinedButton.icon(
            onPressed: _busy
                ? null
                : () => _pickDate(
                    current: _newDate,
                    onPicked: (date) {
                      setState(() => _newDate = date);
                      _invalidatePreview();
                    },
                  ),
            icon: const AnimatedAppIcon(
              AppIcon.myDay,
              excludeFromSemantics: true,
            ),
            label: Text(
              _newDate == null
                  ? 'Elegir nueva fecha'
                  : 'Entregar el ${formatDay(_newDate!)}',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _pickTime(
                          _windowStart,
                          (t) => setState(() => _windowStart = t),
                        ),
                  child: Text('Desde ${_windowStart.format(context)}'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _pickTime(
                          _windowEnd,
                          (t) => setState(() => _windowEnd = t),
                        ),
                  child: Text('Hasta ${_windowEnd.format(context)}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _reason,
            enabled: !_busy,
            maxLines: 2,
            onChanged: (_) => _invalidatePreview(),
            decoration: const InputDecoration(labelText: 'Motivo (opcional)'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _notifyCustomer,
            onChanged: _busy
                ? null
                : (value) {
                    setState(() => _notifyCustomer = value);
                    _invalidatePreview();
                  },
            title: const Text('Avisar al cliente'),
          ),
        ],
      ),
    );
  }

  Widget _previewCard(ThemeData theme, RescheduleShipmentsResult preview) {
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final affected = preview.count ?? 0;
    final shipments = preview.shipments ?? const <Shipments2>[];
    final skipped = preview.skipped ?? const <Skipped>[];
    final applied = preview.applied == true;
    return SectionCard(
      title: applied ? 'Resultado' : 'Vista previa',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            affected == 0
                ? 'Ningún pedido entra en este alcance.'
                : applied
                ? 'Se reprogramaron $affected '
                      '${affected == 1 ? 'pedido' : 'pedidos'}.'
                : 'Se reprogramarían $affected '
                      '${affected == 1 ? 'pedido' : 'pedidos'}.',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (skipped.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              '${skipped.length} se omiten (ya cerrados o fuera de alcance).',
              style: muted,
            ),
          ],
          for (final s in shipments) ...[
            const Divider(height: 16),
            _PreviewRow(
              title: _codeFor(s.externalId),
              subtitle: _rowSubtitle(s.customerName, s.currentDate),
            ),
          ],
          if (skipped.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text('Omitidos', style: theme.textTheme.titleSmall),
            for (final s in skipped) ...[
              const SizedBox(height: 8),
              _PreviewRow(
                title: _codeFor(s.externalId),
                subtitle: _skippedReason(s.reason),
                tone: PillTone.warning,
                pill: 'Omitido',
              ),
            ],
          ],
        ],
      ),
    );
  }

  String _codeFor(String? externalId) =>
      firstOrderCode([externalId]) ?? 'Pedido';

  String? _rowSubtitle(String? customerName, DateTime? currentDate) {
    final parts = <String>[
      if (customerName != null && customerName.isNotEmpty) customerName,
      if (currentDate != null) 'Hoy: ${formatDay(currentDate)}',
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  String _skippedReason(String? reason) => switch (reason) {
    'closed:delivered' => 'Ya entregado',
    'closed:failed' => 'Ya fallido',
    'closed:cancelled' => 'Ya anulado',
    final other? when other.isNotEmpty => other,
    _ => 'No se puede reprogramar',
  };
}

/// Fila de la vista previa: código del pedido + detalle, con un distintivo
/// opcional (p. ej. "Omitido").
class _PreviewRow extends StatelessWidget {
  const _PreviewRow({
    required this.title,
    this.subtitle,
    this.pill,
    this.tone = PillTone.neutral,
  });

  final String title;
  final String? subtitle;
  final String? pill;
  final PillTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              if (subtitle != null)
                Text(subtitle!, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        if (pill != null) ...[
          const SizedBox(width: 8),
          StatusPill(pill!, tone: tone),
        ],
      ],
    );
  }
}
