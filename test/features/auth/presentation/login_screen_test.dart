import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logistics_app/core/icons/icons.dart';
import 'package:logistics_app/core/network/api_exception.dart';
import 'package:logistics_app/features/auth/domain/entities/login_result.dart';
import 'package:logistics_app/features/auth/domain/entities/two_factor_enrollment.dart';
import 'package:logistics_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:logistics_app/features/auth/domain/usecases/sign_in.dart';
import 'package:logistics_app/features/auth/presentation/login_screen.dart';
import 'package:logistics_app/features/auth/presentation/widgets/auth_header.dart';
import '../../../support/app_icon_finders.dart';
import '../../../support/button_finders.dart';

// Pantalla de login: encabezado de marca, dos campos y un único botón
// "Ingresar". No tiene selección de rol ni botones de dev (el rol lo da el
// backend). Se override signInProvider con un repositorio falso para no tocar
// red ni sesión real.

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({this.error, this.gate});

  final Object? error;
  final Completer<void>? gate;
  bool loginCalled = false;
  String? lastEmail;
  String? lastPassword;

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
  }) async {
    loginCalled = true;
    lastEmail = email;
    lastPassword = password;
    if (gate != null) await gate!.future;
    if (error != null) throw error!;
    return const LoginSignedIn();
  }

  @override
  Future<void> verifyTwoFactor({
    required String challengeId,
    required String code,
  }) async {}

  @override
  Future<TwoFactorEnrollment> enrollTwoFactor() => throw UnimplementedError();

  @override
  Future<void> confirmTwoFactor(String code) async {}

  @override
  Future<void> disableTwoFactor({String? code, String? password}) async {}

  @override
  Future<void> forgotPassword(String email) async {}

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String password,
  }) async {}
}

/// Repo con respuestas en secuencia: el i-ésimo login usa `errors[i]`
/// (`null` = éxito). Permite reproducir fallo→reintento. `secondGate`, si se
/// pasa, hace esperar al 2do intento para observar el fotograma de "cargando".
class _SequencedAuthRepository extends _FakeAuthRepository {
  _SequencedAuthRepository({required this.errors, this.secondGate});

  final List<Object?> errors;
  final Completer<void>? secondGate;
  int _calls = 0;

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
  }) async {
    final index = _calls++;
    loginCalled = true;
    lastEmail = email;
    lastPassword = password;
    if (index == 1 && secondGate != null) await secondGate!.future;
    final error = index < errors.length ? errors[index] : null;
    if (error != null) throw error;
    return const LoginSignedIn();
  }
}

Future<void> _pump(WidgetTester tester, _FakeAuthRepository repo) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [signInProvider.overrideWithValue(SignIn(repo))],
      child: const MaterialApp(home: LoginScreen()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('muestra el encabezado de marca, los campos y el botón', (
    tester,
  ) async {
    await _pump(tester, _FakeAuthRepository());

    expect(find.byType(AuthHeader), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('DisTrack')), findsWidgets);
    expect(find.text('Ingresá a tu cuenta'), findsOneWidget);
    expect(find.text('Usuario o correo'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(findButtonWithText<FilledButton>('Ingresar'), findsOneWidget);
    // Dos campos: usuario y contraseña.
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('NO hay selección de rol ni botones de desarrollo', (
    tester,
  ) async {
    await _pump(tester, _FakeAuthRepository());

    // Ningún rol se ofrece como opción en el login (el rol sale del backend).
    expect(find.text('Chofer'), findsNothing);
    expect(find.text('Preparador / andén'), findsNothing);
    expect(find.text('Tienda'), findsNothing);
    expect(find.text('Transportista externo'), findsNothing);
    expect(find.text('Supervisor'), findsNothing);
    expect(find.textContaining('Entrar como'), findsNothing);
    // Sin desplegables ni selección de rol.
    expect(find.byType(DropdownButton<Object?>), findsNothing);
    expect(find.byType(SegmentedButton<Object?>), findsNothing);
    // Un solo botón de acción.
    expect(findButton<FilledButton>(), findsOneWidget);
  });

  testWidgets('campos vacíos: muestra aviso y NO intenta ingresar', (
    tester,
  ) async {
    final repo = _FakeAuthRepository();
    await _pump(tester, repo);

    await tester.tap(find.text('Ingresar'));
    await tester.pump();

    expect(find.text('Ingresá tu usuario y contraseña.'), findsOneWidget);
    expect(repo.loginCalled, isFalse);
  });

  testWidgets('credenciales ok: envía el usuario recortado, sin error', (
    tester,
  ) async {
    final repo = _FakeAuthRepository();
    await _pump(tester, repo);

    await tester.enterText(find.byType(TextField).first, '  user@x.com  ');
    await tester.enterText(find.byType(TextField).last, 'secret');
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();

    expect(repo.loginCalled, isTrue);
    expect(repo.lastEmail, 'user@x.com'); // recortado
    expect(repo.lastPassword, 'secret');
    // Sin aviso de error en pantalla.
    expect(find.text('Usuario o contraseña incorrectos.'), findsNothing);
  });

  testWidgets('credenciales inválidas: muestra el error sin salir del login', (
    tester,
  ) async {
    final repo = _FakeAuthRepository(
      error: const ApiException(
        status: 401,
        title: 'No se pudo ingresar',
        detail: 'Usuario o contraseña incorrectos.',
      ),
    );
    await _pump(tester, repo);

    await tester.enterText(find.byType(TextField).first, 'user@x.com');
    await tester.enterText(find.byType(TextField).last, 'mala');
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();

    // El error viaja por el listener a un SnackBar (showErrorSnack usa .message).
    expect(find.text('Usuario o contraseña incorrectos.'), findsOneWidget);
    // Sigue en el login (no se deslogueó ni navegó).
    expect(find.text('Ingresar'), findsOneWidget);
  });

  testWidgets(
    '401 sin detalle: igual dice "incorrectos", no "Sesión no válida"',
    (tester) async {
      // Si el backend NO manda detail, el .message del 401 caería al título
      // ("Sesión no válida" vía _titleForStatus), confuso al ingresar. El login
      // fuerza un texto claro para cualquier 401 de credenciales.
      final repo = _FakeAuthRepository(
        error: const ApiException(status: 401, title: 'Sesión no válida'),
      );
      await _pump(tester, repo);

      await tester.enterText(find.byType(TextField).first, 'user@x.com');
      await tester.enterText(find.byType(TextField).last, 'mala');
      await tester.tap(find.text('Ingresar'));
      await tester.pumpAndSettle();

      expect(find.text('Usuario o contraseña incorrectos.'), findsOneWidget);
      expect(find.text('Sesión no válida'), findsNothing);
      expect(find.text('Ingresar'), findsOneWidget);
    },
  );

  testWidgets('reintento tras un fallo: NO reaparece el error anterior', (
    tester,
  ) async {
    // Repo que falla el 1er intento (401) y deja pasar el 2do (con compuerta
    // para observar el fotograma de "cargando").
    final gate = Completer<void>();
    final repo = _SequencedAuthRepository(
      errors: [
        const ApiException(
          status: 401,
          title: 'No se pudo ingresar',
          detail: 'Usuario o contraseña incorrectos.',
        ),
        null, // 2do intento: ok
      ],
      secondGate: gate,
    );
    await _pump(tester, repo);

    await tester.enterText(find.byType(TextField).first, 'user@x.com');
    await tester.enterText(find.byType(TextField).last, 'mala');
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();
    // 1er intento: se ve el error.
    expect(find.text('Usuario o contraseña incorrectos.'), findsOneWidget);

    // 2do intento (ahora con la contraseña correcta).
    await tester.enterText(find.byType(TextField).last, 'buena');
    await tester.tap(find.text('Ingresar'));
    // El tap dispara submit → AsyncLoading (que conserva el error previo). Se
    // deja que el aviso viejo termine de salir (clearSnackBars anima); el 2do
    // intento sigue en curso (gated), así que el estado sigue en "cargando".
    await tester.pump(); // submit
    await tester.pump(const Duration(seconds: 1)); // el snack viejo se va

    // AQUÍ estaba el bug: la transición a "cargando" reaparecía el aviso viejo
    // (copyWithPrevious). Con el intento aún cargando, NO debe haber error.
    expect(find.text('Usuario o contraseña incorrectos.'), findsNothing);

    gate.complete();
    await tester.pumpAndSettle();
    // El 2do intento fue exitoso: tampoco hay error.
    expect(find.text('Usuario o contraseña incorrectos.'), findsNothing);
  });

  testWidgets('mientras carga: muestra spinner y deshabilita el botón', (
    tester,
  ) async {
    final gate = Completer<void>();
    final repo = _FakeAuthRepository(gate: gate);
    await _pump(tester, repo);

    await tester.enterText(find.byType(TextField).first, 'user@x.com');
    await tester.enterText(find.byType(TextField).last, 'secret');
    await tester.tap(find.text('Ingresar'));
    await tester.pump(); // dispara submit → AsyncLoading

    // El botón muestra el loader animado de marca (sincronizando) y queda
    // deshabilitado.
    expect(
      find.descendant(
        of: findButton<FilledButton>(),
        matching: findAppIconInState(AppIcon.syncing, AppIconState.loading),
      ),
      findsOneWidget,
    );
    final button = tester.widget<FilledButton>(findButton<FilledButton>());
    expect(button.onPressed, isNull);

    gate.complete();
    await tester.pumpAndSettle();
    // Terminó la carga: vuelve el texto "Ingresar".
    expect(find.text('Ingresar'), findsOneWidget);
  });

  testWidgets('el ojo alterna la contraseña entre puntos y texto', (
    tester,
  ) async {
    await _pump(tester, _FakeAuthRepository());

    TextField passwordField() =>
        tester.widget<TextField>(find.byType(TextField).last);

    expect(passwordField().obscureText, isTrue);
    expect(find.byTooltip('Mostrar contraseña'), findsOneWidget);
    expect(
      findAppIconInState(AppIcon.visibility, AppIconState.idle),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Mostrar contraseña'));
    await tester.pump();
    expect(passwordField().obscureText, isFalse);
    // Contraseña visible: el ojo tachado queda activo.
    expect(
      findAppIconInState(AppIcon.visibilityOff, AppIconState.active),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Ocultar contraseña'));
    await tester.pump();
    expect(passwordField().obscureText, isTrue);
    expect(
      findAppIconInState(AppIcon.visibility, AppIconState.idle),
      findsOneWidget,
    );
  });

  testWidgets('sin conexión: no promete reintento automático y ofrece '
      '"Reintentar"', (tester) async {
    final repo = _FakeAuthRepository(
      error: const ApiException(
        status: 0,
        title: 'Sin conexión',
        isConnectionError: true,
      ),
    );
    await _pump(tester, repo);
    await tester.enterText(find.byType(TextField).first, 'chofer@dismac.bo');
    await tester.enterText(find.byType(TextField).last, 'secreta');

    await tester.tap(findButtonWithText<FilledButton>('Ingresar'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      find.text(
        'No se pudo conectar con el servidor. Revisá tu señal e intentá de '
        'nuevo.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('se reintentará'), findsNothing);

    // "Reintentar" vuelve a enviar el login con los mismos datos.
    repo.loginCalled = false;
    // Espera a que el aviso termine de entrar (si no, el toque cae debajo).
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Reintentar'));
    await tester.pump();
    expect(repo.loginCalled, isTrue);
    expect(repo.lastEmail, 'chofer@dismac.bo');
  });
}
