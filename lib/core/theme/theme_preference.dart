import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/token_store.dart';

/// Preferencia de tema del dispositivo (claro / oscuro / seguir al sistema),
/// elegida en Ajustes y persistida en el almacén seguro (sobrevive a cerrar
/// sesión y reiniciar el teléfono).
///
/// Por defecto sigue al sistema: el teléfono en oscuro de noche pone la app en
/// oscuro sin que el chofer toque nada. El chofer puede fijarlo a mano si
/// quiere (p. ej. dejarlo siempre en claro para el sol).
///
/// Arranca en `system` y carga el valor guardado en segundo plano: el primer
/// cuadro nunca espera al almacén. Si el usuario cambia el valor antes de que
/// termine la carga, gana el cambio del usuario.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  /// Clave en el almacén seguro.
  static const storageKey = 'pref_theme_mode';

  bool _changedByUser = false;
  Future<void>? _loading;

  @override
  ThemeMode build() {
    _loading = _load();
    unawaited(_loading);
    return ThemeMode.system;
  }

  /// Espera la lectura del valor guardado (la usa `main.dart`, en paralelo con
  /// el resto del arranque, para que el primer cuadro ya salga con el tema
  /// correcto y no cambie de golpe al abrir).
  Future<void> ensureLoaded() => _loading ?? Future<void>.value();

  Future<void> _load() async {
    try {
      final raw = await ref.read(tokenStoreProvider).readPref(storageKey);
      if (!ref.mounted || _changedByUser || raw == null) return;
      state = _parse(raw);
    } on Object {
      // Almacén no disponible (test sin plugin, keystore dañado): queda el
      // valor por defecto. Es una preferencia visual, no es crítica.
    }
  }

  /// Fija el modo de tema y lo guarda.
  Future<void> set(ThemeMode value) async {
    _changedByUser = true;
    state = value;
    try {
      await ref
          .read(secureStorageProvider)
          .write(key: storageKey, value: value.name);
    } on Object {
      // Si no se pudo guardar, igual rige para esta sesión de la app.
    }
  }

  static ThemeMode _parse(String raw) => switch (raw) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}

/// Modo de tema elegido. `app.dart` lo usa para `MaterialApp.themeMode`
/// (salvo que el alto contraste fuerce claro).
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
