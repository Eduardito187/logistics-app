import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icons.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/scanning/scanner_screen.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/field_icon.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/status_pill.dart';
import '../data/warehouse_locations_data_source.dart';
import '../domain/warehouse_location.dart';
import '../domain/warehouse_query.dart';

/// Buscador de ubicación por SKU (bodega): el preparador escribe o escanea un
/// SKU y ve en qué zona/pasillo/rack/casillero está el producto y cuánto hay.
///
/// Es solo lectura online. Sin búsqueda invita a buscar; sin resultados lo
/// dice. La guía legible ([WarehouseLocation.displayPath]) se muestra en grande.
class SkuLocationScreen extends ConsumerStatefulWidget {
  const SkuLocationScreen({super.key, this.initialSku});

  /// SKU con el que abre (p. ej. el que venía de otra pantalla).
  final String? initialSku;

  @override
  ConsumerState<SkuLocationScreen> createState() => _SkuLocationScreenState();
}

class _SkuLocationScreenState extends ConsumerState<SkuLocationScreen> {
  late final TextEditingController _search = TextEditingController(
    text: widget.initialSku ?? '',
  );
  final FocusNode _focus = FocusNode();

  /// SKU que se está buscando (la clave de la consulta). `null` = todavía nada.
  String? _sku;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialSku?.trim() ?? '';
    if (initial.isNotEmpty) _sku = initial;
  }

  @override
  void dispose() {
    _search.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _searchFor(String raw) {
    final sku = raw.trim();
    if (sku.isEmpty) return;
    setState(() => _sku = sku);
  }

  Future<void> _scan() async {
    final code = await scanCode(
      context,
      title: 'Escanear SKU',
      helper: 'Apuntá al código de barras del producto.',
    );
    if (code == null || !mounted) return;
    _search.text = code;
    _searchFor(code);
  }

  @override
  Widget build(BuildContext context) {
    final sku = _sku;
    return Scaffold(
      appBar: AppBar(title: const Text('Ubicación por SKU')),
      body: ResponsiveBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _search,
                      focusNode: _focus,
                      textInputAction: TextInputAction.search,
                      autocorrect: false,
                      onSubmitted: _searchFor,
                      decoration: InputDecoration(
                        prefixIconConstraints: FieldIcon.prefixConstraints,
                        prefixIcon: FieldIcon(
                          icon: AppIcon.search,
                          focusNode: _focus,
                        ),
                        labelText: 'SKU del producto',
                        hintText: 'Escribí o escaneá el SKU',
                        suffixIcon: IconButton(
                          tooltip: 'Buscar',
                          icon: const AnimatedAppIcon(
                            AppIcon.arrowForward,
                            size: 20,
                          ),
                          onPressed: () => _searchFor(_search.text),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox.square(
                    dimension: 56,
                    child: IconButton.filled(
                      tooltip: 'Escanear SKU',
                      onPressed: _scan,
                      icon: const AnimatedAppIcon(AppIcon.scan),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: sku == null
                  ? const EmptyState(
                      icon: AppIcon.search,
                      title: 'Buscá un producto',
                      message:
                          'Escribí o escaneá el SKU para ver en qué parte de '
                          'la bodega está y cuánto hay.',
                    )
                  : _Results(sku: sku),
            ),
          ],
        ),
      ),
    );
  }
}

/// Resultados de un SKU: maneja cargando/error/vacío y pinta las ubicaciones.
class _Results extends ConsumerWidget {
  const _Results({required this.sku});

  final String sku;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = WarehouseQuery(sku: sku);
    final value = ref.watch(warehouseLocationsProvider(query));
    return AsyncValueView<List<WarehouseLocation>>(
      value: value,
      onRetry: () => ref.invalidate(warehouseLocationsProvider(query)),
      data: (locations) {
        if (locations.isEmpty) {
          return EmptyState(
            icon: AppIcon.place,
            title: 'Sin ubicaciones',
            message: 'No hay ubicaciones con stock para el SKU $sku.',
          );
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final location in locations)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: LocationCard(location: location),
              ),
          ],
        );
      },
    );
  }
}

/// Tarjeta de una ubicación: la guía legible en grande, el SKU, la cantidad y
/// el código de la ubicación.
class LocationCard extends StatelessWidget {
  const LocationCard({super.key, required this.location});

  final WarehouseLocation location;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AnimatedAppIcon(AppIcon.place, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  location.displayPath,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          StatusPill('${location.quantity} en stock', tone: PillTone.info),
          const SizedBox(height: 10),
          Text('SKU ${location.sku}', style: muted),
          if (location.code.isNotEmpty)
            Text('Ubicación ${location.code}', style: muted),
        ],
      ),
    );
  }
}
