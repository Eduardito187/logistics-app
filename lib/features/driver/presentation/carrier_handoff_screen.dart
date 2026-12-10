import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/export.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/location/location_service.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/submit_feedback.dart';
import '../../../core/scanning/scanner_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/section_card.dart';
import '../data/datasources/carrier_hubs_data_source.dart';
import '../domain/carrier_hub.dart';
import 'controllers/locally_settled_stops.dart';
import 'driver_common.dart';

/// Entregar al TRANSPORTISTA (carrier handoff): el camión deja el pedido en el
/// hub del transportista tercerizado. NO es una entrega al cliente: cierra la
/// parada como "entregado al transportista" (el transportista hace la entrega
/// final). Se marca claramente para que el chofer no lo confunda con un POD.
///
/// El hub se elige de un SELECTOR poblado por
/// `GET /app/deliveries/{shipmentId}/carrier-hubs` (vía [carrierHubsProvider]):
/// el chofer no tipea el `carrier_hub_node_id`. Si el backend no devuelve hubs
/// (o está sin red) cae al ingreso manual + escaneo. El `carrier_id` se
/// autocompleta desde el hub elegido y queda editable.
class CarrierHandoffScreen extends ConsumerStatefulWidget {
  const CarrierHandoffScreen({super.key, required this.stop});

  final DriverRouteStop stop;

  @override
  ConsumerState<CarrierHandoffScreen> createState() =>
      _CarrierHandoffScreenState();
}

class _CarrierHandoffScreenState extends ConsumerState<CarrierHandoffScreen> {
  final TextEditingController _node = TextEditingController();
  final TextEditingController _carrier = TextEditingController();
  bool _busy = false;

  /// Hub elegido en el selector (si hay lista). `null` = ingreso manual.
  CarrierHub? _selectedHub;

  /// El chofer forzó el ingreso manual del nodo (aunque haya hubs).
  bool _manual = false;

  @override
  void initState() {
    super.initState();
    // GPS caliente al entrar: al registrar, el fix ya está y no se espera.
    ref.read(locationServiceProvider).prefetch();
  }

  @override
  void dispose() {
    _node.dispose();
    _carrier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ready = _node.text.trim().isNotEmpty;
    return Scaffold(
      appBar: AppBar(title: const Text('Entregar al transportista')),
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
                onPressed: ready && !_busy ? _register : null,
                icon: AnimatedAppIcon(
                  AppIcon.success,
                  state: _busy ? AppIconState.loading : AppIconState.idle,
                ),
                label: const Text('Entregar al transportista'),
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
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const AnimatedAppIcon(
                    AppIcon.incident,
                    size: 22,
                    color: AppColors.hcWarning,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Esto NO es una entrega al cliente: el pedido queda en '
                      'manos del transportista, que hace la entrega final.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              title: '1. Hub del transportista',
              child: _hubSection(),
            ),
            const SizedBox(height: 16),
            SectionCard(
              title: '2. Transportista (opcional)',
              child: TextField(
                controller: _carrier,
                enabled: !_busy,
                decoration: const InputDecoration(
                  labelText: 'Transportista (carrier_id)',
                  hintText: 'Dejalo vacío si no lo sabés',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Selector de hub: dropdown poblado por el backend; si no hay hubs (o está
  /// sin red) cae al ingreso manual. Nunca bloquea al chofer.
  Widget _hubSection() {
    final hubsAsync = ref.watch(carrierHubsProvider(widget.stop.shipmentId));
    return hubsAsync.when(
      loading: () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const LinearProgressIndicator(),
          const SizedBox(height: 12),
          _manualEntry(),
        ],
      ),
      error: (_, _) => _manualEntry(),
      data: (hubs) {
        if (hubs.isEmpty || _manual) return _manualEntry();
        // Si la lista se refrescó, el hub elegido podría ya no estar: el
        // Dropdown exige que `value` sea uno de los items (o null).
        final selected = hubs.contains(_selectedHub) ? _selectedHub : null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<CarrierHub>(
              value: selected,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Elegí el hub'),
              items: [
                for (final hub in hubs)
                  DropdownMenuItem<CarrierHub>(
                    value: hub,
                    child: Text(
                      _hubLabel(hub),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: _busy ? null : _selectHub,
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: _busy ? null : () => setState(() => _manual = true),
              icon: const AnimatedAppIcon(AppIcon.keyboard),
              label: const Text('Ingresar el nodo a mano'),
            ),
          ],
        );
      },
    );
  }

  /// Ingreso manual del nodo + escaneo (respaldo cuando no hay hubs o sin red).
  Widget _manualEntry() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _node,
          enabled: !_busy,
          decoration: const InputDecoration(
            labelText: 'Nodo del hub (carrier_hub_node_id)',
            hintText: 'Escaneá o escribí el nodo',
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _busy ? null : _scanNode,
          icon: const AnimatedAppIcon(AppIcon.scan),
          label: const Text('Escanear nodo'),
        ),
      ],
    );
  }

  /// Texto del hub en el selector: nombre + código + ciudad cuando existen.
  String _hubLabel(CarrierHub hub) {
    final parts = <String>[
      hub.name,
      if (hub.nodeCode != null && hub.nodeCode!.trim().isNotEmpty)
        '· ${hub.nodeCode}',
      if (hub.city != null && hub.city!.trim().isNotEmpty) '· ${hub.city}',
    ];
    return parts.join(' ');
  }

  /// Al elegir un hub: fija el nodo y autocompleta el transportista si se sabe.
  void _selectHub(CarrierHub? hub) {
    if (hub == null) return;
    setState(() {
      _selectedHub = hub;
      _node.text = hub.nodeId;
      if (hub.carrierId != null && hub.carrierId!.trim().isNotEmpty) {
        _carrier.text = hub.carrierId!;
      }
    });
  }

  Future<void> _scanNode() async {
    final code = await scanCode(
      context,
      title: 'Escanear nodo',
      helper: 'Apuntá al código del hub del transportista',
      formats: kLabelScanFormats,
    );
    if (code != null && mounted) setState(() => _node.text = code.trim());
  }

  Future<void> _register() async {
    final nodeId = _node.text.trim();
    if (nodeId.isEmpty) return;
    final carrierId = _carrier.text.trim();
    setState(() => _busy = true);
    try {
      final fix = await currentFix(ref);
      if (!mounted) return;
      final now = DateTime.now();
      final outcome = await ref
          .read(offlineQueueProvider)
          .submit(
            kind: 'carrierHandoff',
            payload: <String, Object?>{
              '@shipmentId': widget.stop.shipmentId,
              'carrier_hub_node_id': nodeId,
              'carrier_id': ?(carrierId.isEmpty ? null : carrierId),
              'occurred_at': now.toUtc().toIso8601String(),
              if (fix != null) 'lat': fix.lat,
              if (fix != null) 'lng': fix.lng,
            },
            label: 'Transportista · ${widget.stop.customerName ?? 'parada'}',
            occurredAt: now,
          );
      if (!mounted) return;
      showSubmitOutcome(context, outcome);
      if (outcome != SubmitOutcome.failed) {
        // La parada queda cerrada (handoff) en el teléfono al instante.
        ref
            .read(locallySettledStopsProvider.notifier)
            .settle(widget.stop.id, DriverRouteStopStatus.completed);
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
