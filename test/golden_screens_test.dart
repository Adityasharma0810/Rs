// Visual capture helper: renders key screens to PNG files under
// test/goldens so the UI can be reviewed (run with --update-goldens).

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:raahsetu/app/theme.dart';
import 'package:raahsetu/models/user_model.dart';
import 'package:raahsetu/screens/porter/optimiser_screen.dart';
import 'package:raahsetu/screens/porter/porter_dashboard_screen.dart';
import 'package:raahsetu/screens/porter/porter_earnings_screen.dart';
import 'package:raahsetu/screens/porter/return_loads_screen.dart';
import 'package:raahsetu/screens/porter/route_control_screen.dart';
import 'package:raahsetu/screens/requester/my_requests_screen.dart';
import 'package:raahsetu/screens/requester/post_request_screen.dart';
import 'package:raahsetu/screens/requester/price_breakdown_screen.dart';
import 'package:raahsetu/screens/requester/request_detail_screen.dart';
import 'package:raahsetu/screens/requester/requester_home_screen.dart';
import 'package:raahsetu/screens/requester/tracking_screen.dart';
import 'package:raahsetu/screens/shared/notifications_screen.dart';
import 'package:raahsetu/screens/splash/splash_screen.dart';
import 'package:raahsetu/screens/welcome/welcome_screen.dart';

// The captured screens contain live demo times, so pixel comparison is
// opt-in: flutter test --dart-define=GOLDEN_COMPARE=true (and --update-goldens to
// regenerate the PNGs).
const bool _compare = bool.fromEnvironment('GOLDEN_COMPARE');

String _findFlutterRoot() {
  final String? configuredRoot = Platform.environment['FLUTTER_ROOT'];
  if (configuredRoot != null && configuredRoot.isNotEmpty) {
    return configuredRoot;
  }

  Directory candidate = File(Platform.resolvedExecutable).parent;
  for (int i = 0; i < 8; i++) {
    final File icons = File(
      '${candidate.path}/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
    );
    if (icons.existsSync()) return candidate.path;
    candidate = candidate.parent;
  }
  return '';
}

Future<void> _loadFonts() async {
  final FontLoader manrope = FontLoader('Manrope')
    ..addFont(rootBundle.load('assets/fonts/Manrope.ttf'));
  await manrope.load();
  final File icons = File(
    '${_findFlutterRoot()}/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
  );
  if (icons.existsSync()) {
    final Uint8List bytes = await icons.readAsBytes();
    final FontLoader loader = FontLoader('MaterialIcons')
      ..addFont(Future<ByteData>.value(ByteData.view(bytes.buffer)));
    await loader.load();
  }
}

void main() {
  final TestWidgetsFlutterBinding binding =
      TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel pathProvider = MethodChannel(
    'plugins.flutter.io/path_provider',
  );

  setUpAll(() async {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(pathProvider, (
      call,
    ) async {
      if (call.method == 'getApplicationCacheDirectory') {
        return Directory('.dart_tool').absolute.path;
      }
      throw MissingPluginException(call.method);
    });
    await _loadFonts();
  });
  tearDownAll(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(pathProvider, null);
  });

  final Map<String, Widget> screens = <String, Widget>{
    'splash': const SplashScreen(),
    'welcome': const WelcomeScreen(),
    'requester_home': const RequesterHomeScreen(),
    'post_request': const PostRequestScreen(),
    'my_requests': const MyRequestsScreen(),
    'request_detail': const RequestDetailScreen(requestId: 'FR-2401'),
    'tracking': const TrackingScreen(requestId: 'FR-2407'),
    'price_breakdown': const PriceBreakdownScreen(requestId: 'FR-2402'),
    'porter_dashboard': const PorterDashboardScreen(),
    'optimiser': const OptimiserScreen(),
    'route_control': const RouteControlScreen(tripId: 'TR-3103'),
    'return_loads': const ReturnLoadsScreen(),
    'earnings': const PorterEarningsScreen(),
    'requester_alerts': const NotificationsScreen(
      role: UserRole.requester,
      showBack: false,
    ),
  };

  for (final MapEntry<String, Widget> entry in screens.entries) {
    testWidgets('capture ${entry.key}', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.light,
            debugShowCheckedModeBanner: false,
            home: entry.value,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));

      if (_compare || autoUpdateGoldenFiles) {
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/${entry.key}.png'),
        );
      }
    });
  }
}
