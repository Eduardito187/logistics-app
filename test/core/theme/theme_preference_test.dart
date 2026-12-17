import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/auth/token_store.dart';
import 'package:logistics_app/core/theme/theme_preference.dart';

import '../auth/test_fakes.dart';

// Preferencia de tema (claro/oscuro/sistema): por defecto sigue al sistema,
// persiste al cambiarla y recupera el valor guardado al arrancar.

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('por defecto sigue al sistema', () {
    final container = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(FakeSecureStorage())],
    );
    addTearDown(container.dispose);
    expect(container.read(themeModeProvider), ThemeMode.system);
  });

  test('fijar oscuro cambia el estado y lo guarda por nombre', () async {
    final storage = FakeSecureStorage();
    final container = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);

    await container.read(themeModeProvider.notifier).set(ThemeMode.dark);
    expect(container.read(themeModeProvider), ThemeMode.dark);
    expect(storage.data[ThemeModeNotifier.storageKey], 'dark');

    await container.read(themeModeProvider.notifier).set(ThemeMode.light);
    expect(storage.data[ThemeModeNotifier.storageKey], 'light');
  });

  test('carga el valor guardado al arrancar', () async {
    final storage = FakeSecureStorage()
      ..seed(ThemeModeNotifier.storageKey, 'dark');
    final container = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);
    final sub = container.listen(themeModeProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(themeModeProvider), ThemeMode.dark);
  });

  test('un valor guardado inválido cae en sistema', () async {
    final storage = FakeSecureStorage()
      ..seed(ThemeModeNotifier.storageKey, 'basura');
    final container = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);
    final sub = container.listen(themeModeProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(themeModeProvider), ThemeMode.system);
  });
}
