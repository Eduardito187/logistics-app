import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/models/app_config_data.dart';
import 'package:logistics_app/core/api/models/app_config_field.dart';
import 'package:logistics_app/core/api/models/app_config_map.dart';
import 'package:logistics_app/core/api/models/app_config_support.dart';
import 'package:logistics_app/core/api/models/app_config_version.dart';
import 'package:logistics_app/core/remote_config/remote_config_controller.dart';

// RemoteConfigNotifier: arranca con defaults y los reemplaza cuando el loader
// (seam) entrega la respuesta; si el loader falla, conserva los defaults.

AppConfigData _data() => AppConfigData(
  version: const AppConfigVersion(enforced: false),
  featureFlags: const {},
  map: const AppConfigMap(
    tileUrl: 'https://tiles.dismac.bo/{z}/{x}/{y}.png',
    attribution: '© OSM',
    maxZoom: 19,
  ),
  support: const AppConfigSupport(),
  polling: const {'notifications_seconds': 25},
  field: const AppConfigField(geofenceRadiusM: 75, signatureRequired: false),
);

void main() {
  test('arranca con defaults de inmediato', () {
    final container = ProviderContainer(
      overrides: [
        appConfigLoaderProvider.overrideWithValue(() async => _data()),
      ],
    );
    addTearDown(container.dispose);

    final initial = container.read(remoteConfigProvider);
    expect(initial.loadedFromBackend, isFalse);
  });

  test('tras ensureLoaded reemplaza por los valores del backend', () async {
    final container = ProviderContainer(
      overrides: [
        appConfigLoaderProvider.overrideWithValue(() async => _data()),
      ],
    );
    addTearDown(container.dispose);

    await container.read(remoteConfigProvider.notifier).ensureLoaded();

    final loaded = container.read(remoteConfigProvider);
    expect(loaded.loadedFromBackend, isTrue);
    expect(loaded.geofenceRadiusMeters, 75);
    expect(container.read(arrivalRadiusMetersProvider), 75);
    expect(
      container.read(notificationsPollProvider),
      const Duration(seconds: 25),
    );
    expect(
      container.read(mapTileUrlProvider),
      'https://tiles.dismac.bo/{z}/{x}/{y}.png',
    );
  });

  test('si el loader falla conserva los defaults (no lanza)', () async {
    final container = ProviderContainer(
      overrides: [
        appConfigLoaderProvider.overrideWithValue(
          () async => throw StateError('sin red'),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(remoteConfigProvider.notifier).ensureLoaded();

    expect(container.read(remoteConfigProvider).loadedFromBackend, isFalse);
  });
}
