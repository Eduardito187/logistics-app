import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/features/store/presentation/customer_vehicle_pickup_screen.dart';

import '../../../support/screen_sizes.dart';
import '../store_fixtures.dart';

void main() {
  testOnScreens('retiro en vehículo no se desborda', (tester, screen) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: withTextScale(
            CustomerVehiclePickupScreen(shipment: shipment(id: 'ship-9')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Registrar retiro'), findsOneWidget);
  });
}
