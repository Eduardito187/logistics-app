import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';

/// Valor de `transport_mode` que marca que el cliente retira el envío en su
/// PROPIO vehículo (no es entrega a domicilio ni recojo normal en tienda). Es un
/// string del backend: `customer_pickup_own_vehicle`.
const String kCustomerPickupOwnVehicle = 'customer_pickup_own_vehicle';

/// Lee el `transport_mode` de un envío por **Dio directo**: el modelo generado
/// `Shipment` todavía NO lo expone (el backend lo tiene que sumar a la
/// proyección). Degrada a `null` si no hay red o el backend no lo manda → la
/// acción de "Registrar retiro en vehículo" no aparece y el flujo normal de
/// recojo sigue igual. Cuando el backend exponga `transport_mode` en la ficha,
/// esto pasa al cliente generado y se quita el Dio directo.
class CustomerPickupDataSource {
  const CustomerPickupDataSource(this._ref);

  final Ref _ref;

  /// `transport_mode` del envío, o `null` si no se pudo leer (sin red, 404/405,
  /// o el backend aún no lo expone).
  Future<String?> transportModeOf(String shipmentId) async {
    try {
      final res = await _ref
          .read(dioProvider)
          .get<Map<String, Object?>>(
            '/app/shipments/${Uri.encodeComponent(shipmentId)}',
          );
      final data = res.data?['data'];
      final map = data is Map ? data : res.data;
      final mode = map?['transport_mode'];
      return mode is String && mode.trim().isNotEmpty ? mode.trim() : null;
    } on DioException {
      return null;
    }
  }
}

final customerPickupDataSourceProvider = Provider<CustomerPickupDataSource>(
  CustomerPickupDataSource.new,
);

/// `transport_mode` de un envío. `autoDispose`: solo vive mientras la pantalla
/// del recojo está abierta. Degrada a `null`.
final shipmentTransportModeProvider = FutureProvider.autoDispose
    .family<String?, String>(
      (ref, shipmentId) =>
          ref.read(customerPickupDataSourceProvider).transportModeOf(shipmentId),
    );

/// `true` solo si el envío lo retira el cliente en su propio vehículo.
final isCustomerOwnVehiclePickupProvider = FutureProvider.autoDispose
    .family<bool, String>((ref, shipmentId) async {
      final mode = await ref.watch(
        shipmentTransportModeProvider(shipmentId).future,
      );
      return mode == kCustomerPickupOwnVehicle;
    });
