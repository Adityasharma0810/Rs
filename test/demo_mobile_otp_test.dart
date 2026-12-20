import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raahsetu/app/theme.dart';
import 'package:raahsetu/l10n/l10n.dart';
import 'package:raahsetu/providers/auth_provider.dart';
import 'package:raahsetu/screens/auth/demo_mobile_otp.dart';
import 'package:raahsetu/screens/auth/login_screen.dart';
import 'package:raahsetu/screens/auth/signup_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthException;

class _Auth extends AuthController {
  final calls = <(String, String, String)>[];
  bool confirmEmail = false;
  bool reject = false;

  @override
  Future<AppProfile?> build() async => null;

  @override
  Future<void> signInWithEmail(String email, String password) async {
    calls.add(('login', email, password));
    if (reject) {
      throw const AuthException(
        'Invalid credentials',
        code: 'invalid_credentials',
      );
    }
  }

  @override
  Future<bool> signUpWithEmail(String email, String password) async {
    calls.add(('signup', email, password));
    return !confirmEmail;
  }
}

Future<_Auth> _launch(
  WidgetTester tester,
  String screen, {
  String lang = 'en',
}) async {
  final auth = _Auth();
  final router = GoRouter(
    initialLocation: '/$screen',
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (_, _) => const SignupScreen()),
      GoRoute(
        path: '/splash',
        builder: (_, _) => const Text('Continue to app'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [authControllerProvider.overrideWith(() => auth)],
      child: MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.light,
        locale: Locale(lang),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationsDelegates,
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).at(0), ' user@example.test ');
  await tester.enterText(find.byType(TextField).at(1), 'example-pass');
  return auth;
}

final mobile = find.byType(TextField).at(2);
final otp = find.byKey(const ValueKey('auth-otp'));
final shown = find.byKey(const ValueKey('auth-demo-code'));

Future<void> tapButton(WidgetTester tester, String label) async {
  final button = find.widgetWithText(FilledButton, label);
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  test(
    'Indian mobile numbers accept a country code and reject invalid input',
    () {
      for (final value in [
        '9876543210',
        '+91 98765 43210',
        '919876543210',
        '09876543210',
      ]) {
        expect(demoMobileDigits(value), '9876543210');
      }
      for (final value in [
        '',
        '1234567890',
        '987654321',
        '98765432101',
        '98765abc43210',
        '+44 9876543210',
      ]) {
        expect(demoMobileDigits(value), isNull);
      }
    },
  );

  for (final screen in ['login', 'signup']) {
    final action = screen == 'login' ? 'Sign in' : 'Sign up';
    testWidgets(
      '$screen requires valid phone and correct code for this attempt',
      (tester) async {
        final auth = await _launch(tester, screen);
        expect(find.textContaining('SMS'), findsNothing);
        for (final value in ['', '1111122222']) {
          await tester.enterText(mobile, value);
          await tapButton(tester, 'Get OTP');
          expect(shown, findsNothing);
          expect(find.textContaining('10-digit'), findsOneWidget);
        }
        await tester.enterText(mobile, '+91 98765 43210');
        await tapButton(tester, 'Get OTP');
        expect(find.textContaining('•••••• 3210'), findsOneWidget);
        expect(find.textContaining('SMS'), findsNothing);
        await tester.enterText(otp, '000000');
        await tapButton(tester, action);
        expect(find.text('Enter the six digits shown above.'), findsOneWidget);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(shown, findsNothing);
        await tester.enterText(mobile, '8765432109');
        await tapButton(tester, 'Get OTP');
        expect(find.textContaining('•••••• 2109'), findsOneWidget);
        expect(find.text('000000'), findsNothing);
        final code = tester.widget<Text>(shown).data!;
        expect(code, matches(RegExp(r'^[1-9]\d{5}$')));
        expect(auth.calls, isEmpty);
        await tester.enterText(otp, code);
        await tapButton(tester, action);
        expect(auth.calls, [(screen, 'user@example.test', 'example-pass')]);
        expect(find.text('Continue to app'), findsOneWidget);
      },
    );

    testWidgets('$screen still handles email authentication responses', (
      tester,
    ) async {
      final auth = await _launch(tester, screen);
      auth.reject = true;
      auth.confirmEmail = true;
      await tester.enterText(mobile, '9876543210');
      await tapButton(tester, 'Get OTP');
      await tester.enterText(otp, tester.widget<Text>(shown).data!);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(auth.calls, hasLength(1));
      expect(shown, findsNothing);
      expect(
        find.text(
          screen == 'login'
              ? 'Email or password is incorrect.'
              : 'Check your inbox to confirm your email, then sign in.',
        ),
        findsOneWidget,
      );
    });
  }

  for (final language in ['hi', 'kn']) {
    testWidgets('$language demo works on a small phone', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(360, 720);
      addTearDown(tester.view.reset);
      await _launch(tester, 'login', lang: language);
      expect(find.textContaining('SMS'), findsNothing);
      final l = lookupAppLocalizations(Locale(language));
      await tester.enterText(mobile, '9876543210');
      await tapButton(tester, l.authGetOtp);
      expect(shown, findsOneWidget);
      expect(find.textContaining('SMS'), findsNothing);
      await tester.enterText(otp, tester.widget<Text>(shown).data!);
      await tapButton(tester, l.signInButton);
      expect(find.text('Continue to app'), findsOneWidget);
    });
  }
}
