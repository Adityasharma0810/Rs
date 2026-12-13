import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants/app_colors.dart';
import '../data/repositories/optimization_api_repository.dart';
import '../models/user_model.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/onboarding_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/porter/deviation_alert_screen.dart';
import '../screens/porter/journey_setup_screen.dart';
import '../screens/porter/optimiser_screen.dart';
import '../screens/porter/porter_dashboard_screen.dart';
import '../screens/porter/porter_earnings_screen.dart';
import '../screens/porter/porter_find_loads_screen.dart';
import '../screens/porter/porter_profile_screen.dart';
import '../screens/porter/porter_trip_detail_screen.dart';
import '../screens/porter/porter_trips_screen.dart';
import '../screens/porter/return_loads_screen.dart';
import '../screens/porter/route_control_screen.dart';
import '../screens/language/language_picker_screen.dart';
import '../screens/onboarding/intro_screen.dart';
import '../screens/requester/edit_request_screen.dart';
import '../screens/requester/explore_loads_screen.dart';
import '../screens/requester/matching_porters_screen.dart';
import '../screens/requester/my_requests_screen.dart';
import '../screens/requester/post_request_screen.dart';
import '../screens/requester/price_breakdown_screen.dart';
import '../screens/requester/requester_home_screen.dart';
import '../screens/requester/requester_profile_screen.dart';
import '../screens/requester/request_detail_screen.dart';
import '../screens/requester/tracking_screen.dart';
import '../screens/shared/edit_profile_screen.dart';
import '../screens/shared/notifications_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/welcome/welcome_screen.dart';
import '../widgets/app_logo.dart';
import '../widgets/common.dart';
import 'navigator_keys.dart';
import 'shells.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String language = '/language';
  static const String intro = '/intro';

  // Auth routes
  static const String login = '/login';
  static const String signup = '/signup';
  static const String onboarding = '/onboarding';

  // Requester routes
  static const String requesterHome = '/requester/home';
  static const String requesterRequests = '/requester/requests';
  static const String requesterExplore = '/requester/explore';
  static const String requesterAlerts = '/requester/alerts';
  static const String requesterProfile = '/requester/profile';

  // Porter routes
  static const String porterHome = '/porter/home';
  static const String porterFind = '/porter/find';
  static const String porterTrips = '/porter/trips';
  static const String porterEarnings = '/porter/earnings';
  static const String porterProfile = '/porter/profile';

  // Shared routes
  static const String notifications = '/notifications';
  static const String editProfile = '/profile/edit';
}

/// Creates a [GoRouter] configured with auth routes and a global 401 handler.
///
/// The [on401] callback is called when the API returns a 401 UNAUTHORIZED
/// response. Implementations should clear the user's session.
GoRouter appRouter({
  required VoidCallback on401,
  bool Function()? isLanguageChosen,
}) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    redirect: (BuildContext context, GoRouterState state) {
      // Splash and welcome are always accessible (they handle auth flow).
      final String loc = state.matchedLocation;
      final bool isPublicRoute =
          loc == AppRoutes.splash ||
          loc == AppRoutes.welcome ||
          loc == AppRoutes.language ||
          loc == AppRoutes.intro ||
          loc == AppRoutes.login ||
          loc == AppRoutes.signup ||
          loc == AppRoutes.onboarding;

      if (isLanguageChosen != null &&
          !isLanguageChosen() &&
          loc != AppRoutes.language) {
        return AppRoutes.language;
      }

      if (!isPublicRoute && !_isUserAuthenticated()) {
        return AppRoutes.welcome;
      }
      return null;
    },
    errorBuilder: (BuildContext context, GoRouterState state) =>
        _RouteErrorScreen(uri: state.uri, error: state.error),
    routes: <RouteBase>[
      // ---- Public / auth routes ----
      GoRoute(
        path: AppRoutes.language,
        builder: (BuildContext context, GoRouterState state) =>
            const LanguagePickerScreen(),
      ),
      GoRoute(
        path: AppRoutes.intro,
        builder: (BuildContext context, GoRouterState state) =>
            const IntroScreen(),
      ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (BuildContext context, GoRouterState state) =>
            const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (BuildContext context, GoRouterState state) =>
            const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (BuildContext context, GoRouterState state) =>
            const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (BuildContext context, GoRouterState state) =>
            const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (BuildContext context, GoRouterState state) =>
            const OnboardingScreen(),
      ),

      // ---- Requester routes ----
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            RequesterShell(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.requesterHome,
                builder: (context, state) => const RequesterHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.requesterRequests,
                builder: (context, state) => const MyRequestsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.requesterExplore,
                builder: (context, state) => const ExploreLoadsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.requesterProfile,
                builder: (context, state) => const RequesterProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.requesterAlerts,
        builder: (BuildContext context, GoRouterState state) =>
            const NotificationsScreen(
              role: UserRole.requester,
              showBack: false,
            ),
      ),
      GoRoute(
        path: '/requester/post',
        builder: (BuildContext context, GoRouterState state) =>
            const PostRequestScreen(),
      ),
      GoRoute(
        path: '/requester/request/:id',
        builder: (BuildContext context, GoRouterState state) =>
            RequestDetailScreen(requestId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/requester/request/:id/edit',
        builder: (BuildContext context, GoRouterState state) =>
            EditRequestScreen(requestId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/requester/matches/:id',
        builder: (BuildContext context, GoRouterState state) =>
            MatchingPortersScreen(requestId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/requester/tracking/:id',
        builder: (BuildContext context, GoRouterState state) =>
            TrackingScreen(requestId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/requester/price/:id',
        builder: (BuildContext context, GoRouterState state) =>
            PriceBreakdownScreen(requestId: state.pathParameters['id']!),
      ),

      // ---- Porter routes ----
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            PorterShell(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.porterHome,
                builder: (context, state) => const PorterDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.porterFind,
                builder: (context, state) => const PorterFindLoadsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.porterTrips,
                builder: (context, state) => const PorterTripsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.porterProfile,
                builder: (context, state) => const PorterProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.porterEarnings,
        builder: (BuildContext context, GoRouterState state) =>
            const PorterEarningsScreen(),
      ),
      GoRoute(
        path: '/porter/journey-setup',
        builder: (BuildContext context, GoRouterState state) =>
            const JourneySetupScreen(),
      ),
      GoRoute(
        path: '/porter/optimiser',
        builder: (BuildContext context, GoRouterState state) => OptimiserScreen(
          lastRun: state.extra is OptimizationRunResult
              ? state.extra! as OptimizationRunResult
              : null,
        ),
      ),
      GoRoute(
        path: '/porter/route-control/:tripId',
        builder: (BuildContext context, GoRouterState state) =>
            RouteControlScreen(tripId: state.pathParameters['tripId']!),
      ),
      GoRoute(
        path: '/porter/deviation/:tripId',
        builder: (BuildContext context, GoRouterState state) =>
            DeviationAlertScreen(tripId: state.pathParameters['tripId']!),
      ),
      GoRoute(
        path: '/porter/return-loads',
        builder: (BuildContext context, GoRouterState state) =>
            const ReturnLoadsScreen(),
      ),
      GoRoute(
        path: '/porter/trips/:id',
        builder: (BuildContext context, GoRouterState state) =>
            PorterTripDetailScreen(tripId: state.pathParameters['id']!),
      ),

      // ---- Shared routes ----
      GoRoute(
        path: AppRoutes.notifications,
        builder: (BuildContext context, GoRouterState state) =>
            const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (BuildContext context, GoRouterState state) =>
            const EditProfileScreen(),
      ),
    ],
  );
}

/// Returns true if the user has an active Supabase session.
/// Wrapped in try/catch because Supabase.instance throws if not initialised
/// (e.g. when env vars are not set during tests or offline dev).
bool _isUserAuthenticated() {
  try {
    final session = Supabase.instance.client.auth.currentSession;
    return session != null;
  } on Error {
    // Supabase is not initialised (offline dev or widget tests).
    return false;
  }
}

class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen({required this.uri, this.error});

  final Uri uri;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const RaahSetuLockup(size: 38),
                  const SizedBox(height: 28),
                  ErrorState(
                    title: 'This road leads nowhere',
                    message:
                        'The app could not find "${uri.path}". It may have '
                        'moved, or the link may be incomplete.',
                    onRetry: () => context.go(AppRoutes.welcome),
                  ),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: () => context.go(AppRoutes.splash),
                    icon: const Icon(Icons.home_outlined, size: 18),
                    label: const Text('Go to app home'),
                  ),
                  if (error != null) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(color: AppColors.textMuted, fontSize: 10),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
