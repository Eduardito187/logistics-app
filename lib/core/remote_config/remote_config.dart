import 'package:flutter/foundation.dart';

import '../api/models/app_config_data.dart';
import '../config/app_config.dart';

/// Configuración entregada por el backend (`GET /app/app-config`), ya resuelta
/// a valores que la app usa directo. Es *server-driven*: el backend puede
/// afinar cadencias de refresco, radio de geocerca, tiles del mapa y la versión
/// mínima sin recompilar la app.
///
/// Offline-first: nunca es `null`. Antes de que llegue la respuesta (o si falla)
/// se usan los valores de [RemoteConfig.defaults], que son los históricos
/// cableados en el código y la config de compilación. Cuando la respuesta
/// llega, estos valores se reemplazan.
@immutable
class RemoteConfig {
  const RemoteConfig({
    required this.mapTileUrl,
    required this.mapMaxZoom,
    required this.geofenceRadiusMeters,
    required this.notificationsPoll,
    required this.tasksPoll,
    required this.locationPoll,
    required this.outboxDrainPoll,
    required this.appConfigPoll,
    required this.featureFlags,
    required this.minAppVersion,
    required this.latestAppVersion,
    required this.updateUrl,
    this.loadedFromBackend = false,
  });

  /// Valores por defecto (sin red): los históricos del código + la config de
  /// compilación. Garantizan que la app opere igual aunque `app-config` no
  /// responda nunca.
  factory RemoteConfig.defaults() => RemoteConfig(
    mapTileUrl: AppConfig.mapTilesUrl,
    mapMaxZoom: kDefaultMapMaxZoom,
    geofenceRadiusMeters: kDefaultGeofenceRadiusMeters,
    notificationsPoll: const Duration(seconds: 45),
    tasksPoll: const Duration(seconds: 60),
    locationPoll: const Duration(seconds: 15),
    outboxDrainPoll: const Duration(seconds: 60),
    appConfigPoll: const Duration(seconds: 300),
    featureFlags: const {},
    minAppVersion: null,
    latestAppVersion: null,
    updateUrl: AppConfig.appUpdateUrl.isEmpty ? null : AppConfig.appUpdateUrl,
  );

  /// Resuelve la respuesta del backend sobre [fallback] (normalmente los
  /// [RemoteConfig.defaults]): cada valor ausente o inválido conserva el del
  /// fallback, así un backend parcial nunca degrada la operación.
  factory RemoteConfig.fromApi(
    AppConfigData data, {
    required RemoteConfig fallback,
  }) {
    Duration pollOr(String key, Duration fallbackValue) {
      final seconds = data.polling[key];
      return (seconds != null && seconds > 0)
          ? Duration(seconds: seconds)
          : fallbackValue;
    }

    final tileUrl = data.map.tileUrl.trim();
    final updateUrl = data.version.updateUrl?.trim();
    final minVersion = data.version.minAppVersion?.trim();
    final latestVersion = data.version.latestAppVersion?.trim();
    final geofence = data.field.geofenceRadiusM;

    return RemoteConfig(
      mapTileUrl: tileUrl.isNotEmpty ? tileUrl : fallback.mapTileUrl,
      mapMaxZoom: data.map.maxZoom > 0 ? data.map.maxZoom : fallback.mapMaxZoom,
      geofenceRadiusMeters: geofence > 0
          ? geofence.toDouble()
          : fallback.geofenceRadiusMeters,
      notificationsPoll: pollOr(
        'notifications_seconds',
        fallback.notificationsPoll,
      ),
      tasksPoll: pollOr('tasks_seconds', fallback.tasksPoll),
      locationPoll: pollOr('location_seconds', fallback.locationPoll),
      outboxDrainPoll: pollOr('outbox_drain_seconds', fallback.outboxDrainPoll),
      appConfigPoll: pollOr('app_config_seconds', fallback.appConfigPoll),
      featureFlags: Map.unmodifiable(data.featureFlags),
      minAppVersion: (minVersion != null && minVersion.isNotEmpty)
          ? minVersion
          : fallback.minAppVersion,
      latestAppVersion: (latestVersion != null && latestVersion.isNotEmpty)
          ? latestVersion
          : fallback.latestAppVersion,
      updateUrl: (updateUrl != null && updateUrl.isNotEmpty)
          ? updateUrl
          : fallback.updateUrl,
      loadedFromBackend: true,
    );
  }

  /// URL de los tiles del mapa (`map.tile_url`).
  final String mapTileUrl;

  /// Zoom máximo del mapa (`map.max_zoom`).
  final int mapMaxZoom;

  /// Radio de la geocerca de llegada, en metros (`field.geofence_radius_m`).
  final double geofenceRadiusMeters;

  /// Cadencia de sondeo de notificaciones sin leer (`polling.notifications_seconds`).
  final Duration notificationsPoll;

  /// Cadencia de refresco de tareas/listas (`polling.tasks_seconds`).
  final Duration tasksPoll;

  /// Cadencia de muestreo de ubicación (`polling.location_seconds`).
  final Duration locationPoll;

  /// Cadencia de drenado del outbox (`polling.outbox_drain_seconds`).
  final Duration outboxDrainPoll;

  /// Cada cuánto re-pedir `app-config` (`polling.app_config_seconds`).
  final Duration appConfigPoll;

  /// Banderas de funcionalidad (`feature_flags`).
  final Map<String, bool> featureFlags;

  /// Versión mínima exigida para esta plataforma (`version.min_app_version`),
  /// o `null`. La resuelve el backend según `X-App-Platform`.
  final String? minAppVersion;

  /// Última versión publicada (`version.latest_app_version`), o `null`.
  final String? latestAppVersion;

  /// A dónde actualizar (`version.update_url`), o `null`.
  final String? updateUrl;

  /// `true` cuando los valores vienen del backend (no de [defaults]).
  final bool loadedFromBackend;

  /// Valor de una bandera de funcionalidad (ausente = `false`).
  bool flag(String key) => featureFlags[key] ?? false;
}

/// Zoom máximo por defecto del mapa (coincide con `kMapMaxZoom`).
const int kDefaultMapMaxZoom = 19;

/// Radio por defecto de la geocerca de llegada, en metros (coincide con
/// `kArrivalMeters`). A esta distancia el GPS urbano ya no distingue mejor.
const double kDefaultGeofenceRadiusMeters = 60;
