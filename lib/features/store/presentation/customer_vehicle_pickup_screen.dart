import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/models/shipment.dart';
import '../../../core/auth/session.dart';
import '../../../core/icons/icons.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_body.dart';
import '../../../core/media/photo_picker.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/submit_feedback.dart';
import '../../../core/widgets/app_snack.dart';
import '../../../core/widgets/primary_action_footer.dart';
import '../../../core/widgets/section_card.dart';
import '../../driver/presentation/widgets/evidence_photo_preview.dart';
import '../domain/usecases/enqueue_delivery_photo.dart';
import '../domain/usecases/upload_pod_photo.dart';
import 'unit_scan.dart';
import 'widgets/pickup_pod_cards.dart';

/// Registrar que el CLIENTE retiró el envío en su PROPIO vehículo
/// (`transport_mode: customer_pickup_own_vehicle`). Es distinto del recojo normal
/// en tienda: no hay reparto ni entrega a domicilio, el cliente llega con su
/// vehículo y carga. La prueba es la FOTO (ya no hay firma, decisión del dueño).
///
/// Offline-first (regla 4): el registro NUNCA espera a la red. La foto se intenta
/// subir ya para mandar su referencia real; si no hay red, la foto queda en la
/// cola de fotos (llega después, ligada al envío) y el registro sale con la señal
/// `has_photo: true`. El backend cierra el envío y liga la foto cuando llega.
class CustomerVehiclePickupScreen extends ConsumerStatefulWidget {
  const CustomerVehiclePickupScreen({super.key, required this.shipment});

  final Shipment shipment;

  @override
  ConsumerState<CustomerVehiclePickupScreen> createState() =>
      _CustomerVehiclePickupScreenState();
}

class _CustomerVehiclePickupScreenState
    extends ConsumerState<CustomerVehiclePickupScreen> {
  File? _photo;

  /// Referencia durable de la foto (`data.path` del backend), cuando la subida
  /// alcanzó a terminar. Va como `proof_reference`.
  String? _photoPath;
  Future<String?>? _photoUpload;
  int _photoGeneration = 0;
  bool _busy = false;

  Shipment get _shipment => widget.shipment;

  @override
  void dispose() {
    _evictPreview(_photo);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final missing = _photo == null ? 'sacá la foto del retiro' : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Retiro en vehículo')),
      bottomNavigationBar: PrimaryActionFooter(
        label: 'Registrar retiro',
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
            PickupCustomerCard(shipment: _shipment),
            const SizedBox(height: 16),
            SectionCard(
              title: 'Foto del retiro (obligatorio)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Sacá una foto del cliente cargando su vehículo como prueba '
                    'del retiro.',
                  ),
                  const SizedBox(height: 12),
                  if (_photo != null) ...[
                    EvidencePhotoPreview(path: _photo!.path),
                    const SizedBox(height: 8),
                  ],
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _takePhoto,
                    icon: const AnimatedAppIcon(AppIcon.capture),
                    label: Text(
                      _photo == null ? 'Tomar foto' : 'Volver a tomar',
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

  Future<void> _takePhoto() async {
    final picked = await ref.read(photoPickerProvider)(
      maxWidth: kEvidencePhotoMaxWidth,
      imageQuality: kEvidencePhotoQuality,
    );
    if (picked == null || !mounted) return;
    _evictPreview(_photo);
    final generation = ++_photoGeneration;
    setState(() {
      _photo = File(picked.path);
      _photoPath = null;
    });
    // La subida corre en segundo plano: el registro no la espera (regla 4).
    _photoUpload = _attachPhoto(generation, picked.path);
  }

  /// Intenta subir la foto YA para tener su `path` real; si no se pudo, la deja
  /// en la cola de fotos (llega después, ligada al envío). Nunca lanza.
  Future<String?> _attachPhoto(int generation, String filePath) async {
    final path = await ref
        .read(uploadPodPhotoProvider)
        .call(shipmentId: _shipment.id, filePath: filePath);
    if (generation != _photoGeneration) return null;
    if (path != null) {
      if (mounted) setState(() => _photoPath = path);
      return path;
    }
    try {
      await ref
          .read(enqueueDeliveryPhotoProvider)
          .call(shipmentId: _shipment.id, filePath: filePath, kind: 'pod');
    } on Object {
      if (generation == _photoGeneration && mounted) {
        _evictPreview(_photo);
        setState(() => _photo = null);
        showErrorSnack(
          context,
          'No se pudo guardar la foto. Intentá de nuevo.',
          bottomClearance: kBottomActionClearance,
        );
      }
    }
    return null;
  }

  void _evictPreview(File? file) {
    if (file == null) return;
    ResizeImage(FileImage(file), width: kPhotoPreviewCacheWidth).evict();
  }

  Future<void> _submit() async {
    if (_photo == null) {
      showInfoSnack(
        context,
        'Sacá la foto del retiro.',
        bottomClearance: kBottomActionClearance,
      );
      return;
    }
    setState(() => _busy = true);
    try {
      final fix = await prefetchFix(ref);
      if (!mounted) return;
      // `proof_reference` real si la subida terminó; si no, el registro sale con
      // `has_photo: true` y la foto viaja por su cola (llega después).
      final path = _photoPath ?? await _photoPathOrNull();
      final session = ref.read(sessionProvider);
      final capturedBy = session?.userId?.toString() ?? session?.userName;
      final payload = <String, Object?>{
        '@shipmentId': _shipment.id,
        'proof_kind': 'photo',
        // Señal de que hay una foto aunque todavía no haya subido (patrón de los
        // motivos de no-entrega): el backend la acepta como prueba y liga la
        // foto cuando llega por la cola.
        'has_photo': true,
      };
      if (path != null) payload['proof_reference'] = path;
      if (capturedBy != null) payload['captured_by'] = capturedBy;
      if (fix != null) {
        payload['lat'] = fix.lat;
        payload['lng'] = fix.lng;
      }
      final outcome = await ref
          .read(offlineQueueProvider)
          .submit(
            kind: 'customerPickupOwnVehicle',
            payload: payload,
            label: 'Retiro en vehículo · ${_shipment.externalId}',
          );
      if (!mounted) return;
      showSubmitOutcome(
        context,
        outcome,
        bottomClearance: kBottomActionClearance,
      );
      if (outcome != SubmitOutcome.failed) {
        final navigator = Navigator.of(context);
        if (navigator.canPop()) navigator.pop(true);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Da a la subida en vuelo un margen acotado; si no llega, devuelve `null`
  /// (el registro sale igual, sin esperar a la red).
  Future<String?> _photoPathOrNull() {
    final upload = _photoUpload;
    if (upload == null) return Future.value();
    return upload.timeout(
      const Duration(milliseconds: 1500),
      onTimeout: () => null,
    );
  }
}
