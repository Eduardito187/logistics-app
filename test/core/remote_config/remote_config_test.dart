import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/api/models/app_config_data.dart';
import 'package:logistics_app/core/api/models/app_config_field.dart';
import 'package:logistics_app/core/api/models/app_config_map.dart';
import 'package:logistics_app/core/api/models/app_config_support.dart';
import 'package:logistics_app/core/api/models/app_config_version.dart';
import 'package:logistics_app/core/remote_config/remote_config.dart';

// RemoteConfig: defaults razonables + resolución de la respuesta del backend
// sobre el fallback (valores ausentes/ inválidos conservan el default).

AppConfigData _data({
  String tileUrl = 'https://tiles.dismac.bo/{z}/{x}/{y}.png',
  int maxZoom = 20,
  int geofence = 80,
  Map<String, int>? polling,
  Map<String, bool>? flags,
  String? minVersion = '2.0.0',
  String? updateUrl = 'https://play.google.com/x',
}) => AppConfigData(
  version: AppConfigVersion(
    enforced: true,
    minAppVersion: minVersion,
    latestAppVersion: '2.1.0',
    updateUrl: updateUrl,
  ),
  featureFlags: flags ?? const {'nueva_carga': true},
  map: AppConfigMap(tileUrl: tileUrl, attribution: '© OSM', maxZoom: maxZoom),
  support: const AppConfigSupport(email: 'soporte@dismac.bo'),
  polling:
      polling ??
      const {
        'notifications_seconds': 30,
        'tasks_seconds': 90,
        'location_seconds': 10,
        'outbox_drain_seconds': 120,
        'app_config_seconds': 600,
      },
  field: AppConfigField(geofenceRadiusM: geofence, signatureRequired: false),
);

void main() {
  test('defaults son razonables y no vienen del backend', () {
    final d = RemoteConfig.defaults();
    expect(d.loadedFromBackend, isFalse);
    expect(d.geofenceRadiusMeters, kDefaultGeofenceRadiusMeters);
    expect(d.mapMaxZoom, kDefaultMapMaxZoom);
    expect(d.notificationsPoll, const Duration(seconds: 45));
    expect(d.mapTileUrl, isNotEmpty);
    expect(d.flag('cualquiera'), isFalse);
  });

  test('fromApi mapea todos los valores del backend', () {
    final c = RemoteConfig.fromApi(_data(), fallback: RemoteConfig.defaults());
    expect(c.loadedFromBackend, isTrue);
    expect(c.mapTileUrl, 'https://tiles.dismac.bo/{z}/{x}/{y}.png');
    expect(c.mapMaxZoom, 20);
    expect(c.geofenceRadiusMeters, 80);
    expect(c.notificationsPoll, const Duration(seconds: 30));
    expect(c.tasksPoll, const Duration(seconds: 90));
    expect(c.locationPoll, const Duration(seconds: 10));
    expect(c.outboxDrainPoll, const Duration(seconds: 120));
    expect(c.appConfigPoll, const Duration(seconds: 600));
    expect(c.minAppVersion, '2.0.0');
    expect(c.latestAppVersion, '2.1.0');
    expect(c.updateUrl, 'https://play.google.com/x');
    expect(c.flag('nueva_carga'), isTrue);
  });

  test('valores inválidos/ausentes conservan el fallback', () {
    final fallback = RemoteConfig.defaults();
    final c = RemoteConfig.fromApi(
      _data(
        tileUrl: '   ',
        maxZoom: 0,
        geofence: 0,
        polling: const {'notifications_seconds': 0},
        minVersion: '',
        updateUrl: null,
      ),
      fallback: fallback,
    );
    expect(c.mapTileUrl, fallback.mapTileUrl);
    expect(c.mapMaxZoom, fallback.mapMaxZoom);
    expect(c.geofenceRadiusMeters, fallback.geofenceRadiusMeters);
    expect(c.notificationsPoll, fallback.notificationsPoll);
    // polling sin la clave `tasks_seconds` conserva el fallback.
    expect(c.tasksPoll, fallback.tasksPoll);
    expect(c.minAppVersion, fallback.minAppVersion);
    expect(c.updateUrl, fallback.updateUrl);
  });
}
