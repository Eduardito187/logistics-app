import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../version/app_build_info.dart';
import '../version/version_gate.dart';

/// Control de versión app ↔ backend en cada request de la puerta `/app/*`:
///
/// - Envía `X-App-Version` y `X-App-Build` (para que el backend sepa qué
///   versión opera y pueda rechazar las viejas).
/// - Lee `X-Min-App-Version` de toda respuesta (también de errores) y un 426
///   Upgrade Required, y se los pasa a `versionGateProvider`, que bloquea la
///   app con "Actualizá la app" si la instalada es menor.
class AppVersionInterceptor extends Interceptor {
  AppVersionInterceptor(this._ref);

  final Ref _ref;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final info = _ref.read(appBuildInfoProvider);
    if (info != null) {
      options.headers[VersionHeaders.appVersion] = info.version;
      options.headers[VersionHeaders.appBuild] = info.buildNumber;
    }
    // El mínimo exigido puede variar por plataforma (el backend hace `Vary` por
    // esta cabecera). La app corre en Android/iOS; `web` como respaldo.
    options.headers[VersionHeaders.appPlatform] = _platform;
    handler.next(options);
  }

  /// Plataforma para `X-App-Platform`: `android` | `ios` | `web`.
  static String get _platform {
    if (kIsWeb) return 'web';
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
        return 'ios';
      case TargetPlatform.android:
        return 'android';
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
        return 'web';
    }
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _inspect(response);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    if (response != null) _inspect(response);
    handler.next(err);
  }

  void _inspect(Response<dynamic> response) {
    try {
      final gate = _ref.read(versionGateProvider.notifier);
      final min = response.headers.value(VersionHeaders.minAppVersion);
      if (min != null) gate.reportMinVersion(min);
      if (response.statusCode == 426) {
        // El cuerpo del 426 (RFC 7807) trae extensiones a nivel raíz:
        // `min_app_version` y `update_url` (a dónde apunta el muro).
        final body = response.data;
        String? updateUrl;
        if (body is Map) {
          final rawMin = body['min_app_version'];
          if (rawMin is String) gate.reportMinVersion(rawMin);
          final rawUrl = body['update_url'];
          if (rawUrl is String && rawUrl.isNotEmpty) updateUrl = rawUrl;
        }
        gate.reportUpgradeRequired(updateUrl: updateUrl);
      }
    } on Object {
      // El control de versión nunca debe romper un request.
    }
  }
}
