import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raahsetu/features/assistant/assistant_controller.dart';
import 'package:raahsetu/features/assistant/assistant_models.dart';
import 'package:raahsetu/features/assistant/assistant_sheet.dart';
import 'package:raahsetu/features/assistant/assistant_voice.dart';
import 'package:raahsetu/l10n/l10n.dart';
import 'package:raahsetu/providers/auth_provider.dart';
import 'package:raahsetu/providers/freight_provider.dart';
import 'package:raahsetu/providers/porter_provider.dart';
import 'package:raahsetu/widgets/freight_share.dart';
import 'package:raahsetu/widgets/trip_handoff.dart';
// The url_launcher plugin exposes its test seam through this package.
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import 'fixtures/handoff_demo.dart' hide main;

class DraftLauncher extends UrlLauncherPlatform {
  @override
  Null get linkDelegate => null;
  final drafts = <Uri>[];
  bool available = true;
  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    drafts.add(Uri.parse(url));
    return available;
  }
}

class TestVoice implements AssistantVoice {
  int starts = 0;
  bool fail = true;
  String failure = 'error_busy';
  bool hold = false;
  late void Function(String, bool, double) result;
  late void Function(String) error;
  @override
  Future<bool> init({
    required void Function(String) onStatus,
    required void Function(String) onError,
  }) async {
    error = onError;
    return true;
  }

  @override
  Future<String?> recognitionLocale(String locale) async => locale;
  @override
  Future<void> listen({
    required String speechLocale,
    required void Function(String, bool, double) onResult,
  }) async {
    starts++;
    result = onResult;
    if (hold) return;
    if (fail) {
      error(failure);
    } else {
      onResult('Flowers', true, 0.9);
    }
  }

  @override
  Future<void> stopListening() async => result('Final phrase', true, 0.95);
  @override
  Future<void> cancel() async {}
  @override
  Future<void> dispose() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class PendingTrip extends LocalAssistant {
  int confirmed = 0;
  @override
  AssistantState build() => const AssistantState(
    sessionId: 'test',
    language: 'en-IN',
    messages: [
      ChatMessage(
        id: 'action',
        role: ChatRole.assistant,
        text: 'Ready',
        isReply: true,
        pending: PendingAction(
          actionId: 'update',
          kind: 'trip_progress',
          summary: 'Complete trip trip-1 for KA-DEMO.',
        ),
      ),
    ],
  );
  @override
  Future<ConfirmResult?> confirm(String messageId) async {
    confirmed++;
    return null;
  }
}

Widget app(Widget child, {LocalAssistant? assistant}) => ProviderScope(
  overrides: [
    freightProvider.overrideWith(LocalTrips.new),
    authControllerProvider.overrideWith(LocalDriver.new),
    assistantControllerProvider.overrideWith(
      () => assistant ?? LocalAssistant(),
    ),
  ],
  child: MaterialApp(
    localizationsDelegates: appLocalizationsDelegates,
    home: Scaffold(body: child),
  ),
);

void main() {
  test('Indian, international and invalid recipient numbers', () {
    expect(senderNumber('98765 43210'), '919876543210');
    expect(senderNumber('+91 98765 43210'), '919876543210');
    expect(senderNumber('+44 7700 900123'), '447700900123');
    expect(senderNumber('123'), isNull);
    expect(senderNumber('98?body=1'), isNull);
    expect(senderNumber(''), '');
  });

  testWidgets(
    'fixed demo codes stay hidden and cannot be swapped between stages',
    (t) async {
      await t.pumpWidget(
        app(
          Consumer(
            builder: (context, ref, _) {
              final data = ref.watch(freightProvider).valueOrNull;
              if (data == null) return const SizedBox.shrink();
              return Column(
                children: [
                  TripProgressButton(data.trips.single),
                  Text(data.trips.single.status),
                ],
              );
            },
          ),
        ),
      );
      await t.pumpAndSettle();
      const pickup = '2468';
      const delivery = '1357';
      for (final end in [false, true]) {
        final label = end ? 'Complete trip' : 'Start trip';
        final code = end ? delivery : pickup;
        expect(find.textContaining(code), findsNothing);
        await t.tap(find.text(label));
        await t.pumpAndSettle();
        expect(find.textContaining(pickup), findsNothing);
        expect(find.textContaining(delivery), findsNothing);
        expect(t.widget<TextField>(find.byType(TextField)).obscureText, isTrue);
        await t.enterText(find.byType(TextFormField), end ? pickup : delivery);
        await t.tap(find.text(label).last);
        await t.pumpAndSettle();
        expect(find.textContaining('four digits'), findsOneWidget);
        await t.tap(find.text('Cancel'));
        await t.pumpAndSettle();
        expect(find.text(end ? 'in_transit' : 'accepted'), findsOneWidget);
        await t.tap(find.text(label));
        await t.pumpAndSettle();
        await t.enterText(find.byType(TextFormField), code);
        await t.tap(find.text(label).last);
        await t.pumpAndSettle();
      }
      expect(find.text('completed'), findsOneWidget);
      expect(find.textContaining('Demo only'), findsNothing);
    },
  );

  testWidgets(
    'external drafts preserve details and receipt, never include OTP',
    (t) async {
      final launcher = DraftLauncher();
      final old = UrlLauncherPlatform.instance;
      UrlLauncherPlatform.instance = launcher;
      addTearDown(() => UrlLauncherPlatform.instance = old);
      final profile = await LocalDriver().build();
      final data = LocalTrips.fixture('completed');
      await t.pumpWidget(
        app(
          Builder(
            builder: (ctx) => Column(
              children: [
                TextButton(
                  onPressed: () => showDriverShare(
                    ctx,
                    tripFromApi(data.trips.single),
                    profile,
                  ),
                  child: const Text('Share'),
                ),
                TextButton(
                  onPressed: () =>
                      showDeliveryReceipt(ctx, data.shipments.single),
                  child: const Text('Receipt'),
                ),
              ],
            ),
          ),
        ),
      );
      Future<void> tap(String label) async {
        await t.tap(find.text(label));
        await t.pumpAndSettle();
      }

      await tap('Share');
      await tap('Share on WhatsApp');
      expect(launcher.drafts.single.path, '/');
      await t.enterText(find.byType(TextFormField), '123');
      await tap('SMS');
      expect(launcher.drafts, hasLength(1));
      await t.enterText(find.byType(TextFormField), '9876543210');
      await tap('SMS');
      await tap('Share on WhatsApp');
      final sms = launcher.drafts[1];
      expect(sms.scheme, 'sms');
      expect(sms.path, '+919876543210');
      final wa = launcher.drafts.last;
      expect(wa.host, 'wa.me');
      expect(wa.path, '/919876543210');
      expect(sms.queryParameters['body'], wa.queryParameters['text']);
      for (final s in ['Demo Driver', 'KA-DEMO', '+91 00000 00000', 'trip-1']) {
        expect(wa.queryParameters['text'], contains(s));
      }
      launcher.available = false;
      await tap('SMS');
      expect(find.textContaining('Could not open Messages'), findsOneWidget);
      await t.tap(find.text('Close').last);
      await t.pumpAndSettle();
      await tap('Close');
      launcher.available = true;
      await tap('Receipt');
      await tap('Share on WhatsApp');
      final receipt = launcher.drafts.last.queryParameters['text'];
      for (final s in [
        'Flowers & fruit',
        '100.5 kg',
        's1',
        'Tumakuru',
        'Hoskote',
        'Delivery receipt',
      ]) {
        expect(receipt, contains(s));
      }
      expect(receipt, isNot(contains('OTP')));
      expect(receipt, isNot(contains('Demo Driver')));
    },
  );

  testWidgets(
    'busy mic retries once, keeps typed draft and recovers on retry',
    (t) async {
      final voice = TestVoice();
      final router = GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => const SizedBox())],
      );
      addTearDown(router.dispose);
      await t.pumpWidget(app(AssistantSheet(router: router, voice: voice)));
      await t.pumpAndSettle();
      await t.enterText(find.byType(TextField), 'Ship');
      await t.tap(find.byTooltip('Speak'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
      expect(voice.starts, 2);
      expect(find.textContaining('No audio received'), findsOneWidget);
      expect(find.text('Ship'), findsOneWidget);
      voice.fail = false;
      await t.tap(find.text('Try again'));
      await t.pumpAndSettle();
      expect(find.text('Ship Flowers'), findsOneWidget);
      await t.tap(find.byTooltip('Send'));
      await t.pumpAndSettle();
      expect(find.text('Received Ship Flowers'), findsOneWidget);
    },
  );

  testWidgets(
    'language pack and permission failures allow typing without retry loops',
    (t) async {
      final voice = TestVoice()..failure = 'error_language_unavailable';
      final router = GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => const SizedBox())],
      );
      addTearDown(router.dispose);
      await t.pumpWidget(app(AssistantSheet(router: router, voice: voice)));
      await t.pumpAndSettle();
      await t.tap(find.byTooltip('Speak'));
      await t.pumpAndSettle();
      expect(find.textContaining('language pack'), findsOneWidget);
      voice.failure = 'error_permission';
      await t.tap(find.text('Try again'));
      await t.pumpAndSettle();
      expect(find.textContaining('microphone permission'), findsOneWidget);
      expect(voice.starts, 2);
      await t.enterText(find.byType(TextField), 'Book flowers');
      await t.tap(find.byTooltip('Send'));
      await t.pumpAndSettle();
      expect(find.text('Received Book flowers'), findsOneWidget);
    },
  );

  testWidgets(
    'Stop finishes the phrase once and ignores a stale final callback',
    (t) async {
      final voice = TestVoice()..hold = true;
      final router = GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => const SizedBox())],
      );
      addTearDown(router.dispose);
      await t.pumpWidget(app(AssistantSheet(router: router, voice: voice)));
      await t.pumpAndSettle();
      await t.tap(find.byTooltip('Speak'));
      await t.pumpAndSettle();
      await t.tap(find.byTooltip('Stop'));
      await t.pumpAndSettle();
      voice.result('Stale phrase', true, 1);
      await t.pumpAndSettle();
      expect(find.text('Received Final phrase'), findsOneWidget);
      expect(find.textContaining('Stale phrase'), findsNothing);
    },
  );

  testWidgets('Saathi trip confirmation also requires the final OTP', (
    t,
  ) async {
    final controller = PendingTrip();
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const SizedBox())],
    );
    addTearDown(router.dispose);
    await t.pumpWidget(
      app(
        AssistantSheet(router: router, voice: TestVoice()),
        assistant: controller,
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Confirm'));
    await t.pumpAndSettle();
    expect(controller.confirmed, 0);
    expect(find.textContaining('1357'), findsNothing);
    await t.enterText(find.byType(TextFormField), '2468');
    await t.tap(find.text('Complete trip').last);
    await t.pumpAndSettle();
    expect(controller.confirmed, 0);
    await t.enterText(find.byType(TextFormField), '1357');
    await t.tap(find.text('Complete trip').last);
    await t.pumpAndSettle();
    expect(controller.confirmed, 1);
  });
}
