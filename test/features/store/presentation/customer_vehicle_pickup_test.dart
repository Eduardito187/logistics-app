import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logistics_app/core/auth/session.dart';
import 'package:logistics_app/core/auth/user_role.dart';
import 'package:logistics_app/core/location/location_service.dart';
import 'package:logistics_app/core/media/photo_picker.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/core/offline/offline_queue.dart';
import 'package:logistics_app/features/store/domain/usecases/enqueue_delivery_photo.dart';
import 'package:logistics_app/features/store/domain/usecases/upload_pod_photo.dart';
import 'package:logistics_app/features/store/presentation/customer_vehicle_pickup_screen.dart';

import '../../../support/button_finders.dart';
import '../../../support/fake_photo_picker.dart';
import '../../driver/support/driver_test_support.dart' show FakeLocationService;
import '../pickup_pod_support.dart';
import '../store_fixtures.dart';

class _FakeQueue implements OfflineQueue {
  final List<String> kinds = [];
  final List<Map<String, Object?>> payloads = [];

  @override
  Future<SubmitOutcome> submit({
    required String kind,
    required Map<String, Object?> payload,
    required String label,
    DateTime? occurredAt,
    String? idempotencyKey,
    void Function(ApiException error)? onReject,
  }) async {
    kinds.add(kind);
    payloads.add(payload);
    return SubmitOutcome.sent;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSession extends SessionNotifier {
  @override
  Session? build() =>
      const Session(userName: 'Tienda SCZ', role: UserRole.store, userId: 7);
}

void main() {
  testWidgets(
    'registra el retiro en vehículo: foto + customerPickupOwnVehicle',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 2600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final queue = _FakeQueue();
      final uploaded = <String>[];
      final enqueued = <Map<String, Object?>>[];
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            offlineQueueProvider.overrideWithValue(queue),
            sessionProvider.overrideWith(_FakeSession.new),
            locationServiceProvider.overrideWithValue(FakeLocationService()),
            photoPickerProvider.overrideWithValue(
              FakePhotoPicker(['/tmp/retiro.jpg']).call,
            ),
            uploadPodPhotoProvider.overrideWith(
              (ref) =>
                  FakeUploadPodPhoto(ref, uploaded, path: 'evidencia/1.jpg'),
            ),
            enqueueDeliveryPhotoProvider.overrideWith(
              (ref) => FakeEnqueuePhoto(ref, enqueued),
            ),
          ],
          child: MaterialApp(
            home: CustomerVehiclePickupScreen(shipment: shipment(id: 'ship-9')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Sin foto no se puede: el pie avisa qué falta.
      expect(find.textContaining('Falta:'), findsWidgets);

      await tester.tap(findButtonWithText<OutlinedButton>('Tomar foto'));
      await tester.pumpAndSettle();

      await tester.tap(findButtonWithText<FilledButton>('Registrar retiro'));
      await tester.pumpAndSettle();

      expect(queue.kinds, ['customerPickupOwnVehicle']);
      final payload = queue.payloads.single;
      expect(payload['@shipmentId'], 'ship-9');
      expect(payload['proof_kind'], 'photo');
      expect(payload['has_photo'], true);
      expect(payload['proof_reference'], 'evidencia/1.jpg');
      expect(payload['captured_by'], '7');
      // La subida directa se intentó con la foto tomada.
      expect(uploaded, ['/tmp/retiro.jpg']);
    },
  );
}
