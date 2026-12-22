import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/media/photo_picker.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/submit_feedback.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/primary_action_footer.dart';
import '../../../core/widgets/section_card.dart';
import '../../driver/presentation/widgets/evidence_photo_preview.dart';
import '../data/service_order_data_source.dart';
import '../domain/service_checklist_item.dart';
import '../domain/service_order.dart';

/// Resolver una orden de servicio con evidencia: el técnico marca el checklist
/// y adjunta al menos una foto. Las fotos se suben primero (para obtener sus
/// URLs) y la resolución se encola (idempotente, reintenta). Al cerrar vuelve al
/// detalle con `true`.
class ResolveServiceOrderScreen extends ConsumerStatefulWidget {
  const ResolveServiceOrderScreen({super.key, required this.order});

  final ServiceOrder order;

  @override
  ConsumerState<ResolveServiceOrderScreen> createState() =>
      _ResolveServiceOrderScreenState();
}

class _ResolveServiceOrderScreenState
    extends ConsumerState<ResolveServiceOrderScreen> {
  late final List<_ChecklistDraft> _checklist = [
    for (final item in widget.order.checklist)
      _ChecklistDraft(
        label: item.label,
        passed: item.passed,
        note: TextEditingController(text: item.note ?? ''),
      ),
  ];
  final List<XFile> _photos = <XFile>[];
  bool _busy = false;

  @override
  void dispose() {
    for (final item in _checklist) {
      item.note.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final missing = _photos.isEmpty ? 'sacá al menos una foto' : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Resolver orden')),
      bottomNavigationBar: PrimaryActionFooter(
        label: 'Registrar resolución',
        icon: AppIcon.success,
        busy: _busy,
        missingText: missing == null ? null : 'Falta: $missing.',
        onPressed: _submit,
      ),
      body: ResponsiveBody(
        maxWidth: AppBreakpoints.maxFormWidth,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_checklist.isNotEmpty) ...[
              SectionCard(
                title: 'Checklist',
                child: Column(
                  children: [
                    for (var i = 0; i < _checklist.length; i++)
                      _ChecklistField(
                        draft: _checklist[i],
                        enabled: !_busy,
                        onChanged: (v) =>
                            setState(() => _checklist[i].passed = v),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            SectionCard(
              title: 'Fotos de la visita (obligatorio)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < _photos.length; i++) ...[
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        EvidencePhotoPreview(path: _photos[i].path),
                        IconButton.filledTonal(
                          tooltip: 'Quitar foto',
                          onPressed: _busy
                              ? null
                              : () => setState(() => _photos.removeAt(i)),
                          icon: const AnimatedAppIcon(AppIcon.close, size: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _addPhoto,
                    icon: const AnimatedAppIcon(AppIcon.capture),
                    label: Text(
                      _photos.isEmpty ? 'Tomar foto' : 'Agregar otra foto',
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

  Future<void> _addPhoto() async {
    final photo = await ref.read(photoPickerProvider)(
      maxWidth: kEvidencePhotoMaxWidth,
      imageQuality: kEvidencePhotoQuality,
    );
    if (photo != null && mounted) setState(() => _photos.add(photo));
  }

  Future<void> _submit() async {
    if (_photos.isEmpty) {
      showInfoSnack(
        context,
        'Sacá al menos una foto de la visita.',
        bottomClearance: kBottomActionClearance,
      );
      return;
    }
    setState(() => _busy = true);
    try {
      final dataSource = ref.read(serviceOrderDataSourceProvider);
      // 1) Subir las fotos para obtener sus URLs (prerrequisito de la
      // resolución; requiere red).
      final urls = <String>[];
      for (final photo in _photos) {
        urls.add(
          await dataSource.uploadPhoto(
            serviceOrderId: widget.order.id,
            filePath: photo.path,
          ),
        );
      }
      // 2) Encolar la resolución con las URLs y el checklist (idempotente).
      final outcome = await ref
          .read(offlineQueueProvider)
          .submit(
            kind: 'resolveServiceOrder',
            payload: <String, Object?>{
              '@serviceOrderId': widget.order.id,
              'photo_urls': urls,
              'checklist': [for (final item in _checklist) item.toJson()],
            },
            label: 'Resolución · ${widget.order.code}',
          );
      if (!mounted) return;
      showSubmitOutcome(
        context,
        outcome,
        bottomClearance: kBottomActionClearance,
      );
      if (outcome != SubmitOutcome.failed) Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      // Falló la subida de fotos (sin red o endpoint no disponible todavía).
      if (mounted) {
        showErrorSnack(context, e, bottomClearance: kBottomActionClearance);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

/// Estado editable de un punto del checklist mientras se resuelve.
class _ChecklistDraft {
  _ChecklistDraft({
    required this.label,
    required this.passed,
    required this.note,
  });

  final String label;
  bool passed;
  final TextEditingController note;

  /// Devuelve un mapa JSON (no el objeto): el payload de la cola se persiste en
  /// Drift y se recarga como `Map`, así que debe ser JSON puro.
  Map<String, Object?> toJson() => ServiceChecklistItem(
    label: label,
    passed: passed,
    note: note.text.trim().isEmpty ? null : note.text.trim(),
  ).toJson();
}

class _ChecklistField extends StatelessWidget {
  const _ChecklistField({
    required this.draft,
    required this.enabled,
    required this.onChanged,
  });

  final _ChecklistDraft draft;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(draft.label),
          value: draft.passed,
          onChanged: enabled ? onChanged : null,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: TextField(
            controller: draft.note,
            enabled: enabled,
            decoration: const InputDecoration(
              labelText: 'Nota (opcional)',
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }
}
