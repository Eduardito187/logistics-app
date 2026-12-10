import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/models/app_config_data.dart';
import '../network/dio_client.dart';
import 'remote_config.dart';

/// Carga de `app-config` desde el backend. Seam para tests (se sobreescribe con
/// un fake). Devuelve el `data` del envelope. Es un endpoint PÚBLICO: se puede
/// pedir incluso antes del login.
final appConfigLoaderProvider = Provider<Future<AppConfigData> Function()>((
  ref,
) {
  return () async {
    // El interceptor de versión ya agrega `X-App-Platform` a cada request,
    // así que no hace falta pasarlo acá.
    final response = await ref.read(logisticsApiProvider).auth.getAppConfig();
    return response.data;
  };
});

/// Configuración server-driven. Arranca con [RemoteConfig.defaults] (offline),
/// y la reemplaza cuando llega la respuesta del backend. Nunca lanza: si falla,
/// la app sigue con los valores por defecto.
///
/// `main.dart` puede esperar [ensureLoaded] al arrancar para que el primer
/// mapa/sondeo ya use los valores del backend; igual la app funciona sin eso.
class RemoteConfigNotifier extends Notifier<RemoteConfig> {
  Future<void>? _loading;

  @override
  RemoteConfig build() {
    // No se dispara la red sola: la carga la arranca `main.dart` con
    // [ensureLoaded] tras el primer cuadro. Así, leer este provider (p. ej. la
    // URL de tiles al pintar un mapa) nunca provoca una request inesperada —
    // importante en los tests de pantalla, que no deben tocar la red.
    return RemoteConfig.defaults();
  }

  /// Carga (una sola vez) `app-config`. Nunca lanza.
  Future<void> ensureLoaded() => _loading ??= _load();

  /// Fuerza una recarga (p. ej. tras `polling.app_config_seconds`).
  Future<void> refresh() async {
    _loading = _load();
    await _loading;
  }

  Future<void> _load() async {
    try {
      final data = await ref.read(appConfigLoaderProvider)();
      if (!ref.mounted) return;
      state = RemoteConfig.fromApi(data, fallback: RemoteConfig.defaults());
    } on Object catch (e) {
      // Degradación segura: se conservan los valores por defecto.
      debugPrint('No se pudo leer app-config: $e');
    }
  }
}

final remoteConfigProvider =
    NotifierProvider<RemoteConfigNotifier, RemoteConfig>(
      RemoteConfigNotifier.new,
    );

/// Radio de la geocerca de llegada (metros), server-driven.
final arrivalRadiusMetersProvider = Provider<double>(
  (ref) =>
      ref.watch(remoteConfigProvider.select((c) => c.geofenceRadiusMeters)),
);

/// URL de los tiles del mapa, server-driven.
final mapTileUrlProvider = Provider<String>(
  (ref) => ref.watch(remoteConfigProvider.select((c) => c.mapTileUrl)),
);

/// Cadencia de sondeo de notificaciones sin leer, server-driven.
final notificationsPollProvider = Provider<Duration>(
  (ref) => ref.watch(remoteConfigProvider.select((c) => c.notificationsPoll)),
);
