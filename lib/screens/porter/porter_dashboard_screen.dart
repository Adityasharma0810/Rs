import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/error_mapper.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/trip_route_helper.dart';
import '../../l10n/l10n.dart';
import '../../models/freight_state.dart';
import '../../providers/freight_provider.dart';
import '../../providers/porter_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/pickers.dart';

class PorterDashboardScreen extends ConsumerWidget {
  const PorterDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(porterTripSyncProvider);
    final freight = ref.watch(freightProvider);
    final List<TripModel> upcomingTrips = ref.watch(
      porterUpcomingTripsProvider,
    );
    final metrics = ref.watch(porterMetricsProvider);
    final int unread = ref.watch(porterUnreadProvider);
    final String name = ref.watch(currentPorterProvider).name;
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            try {
              await ref.read(freightProvider.notifier).refresh();
              if (context.mounted) {
                showAppSnackBar(context, l10n.porterHome_dashboardRefreshed);
              }
            } catch (error) {
              if (context.mounted) {
                showAppSnackBar(context, friendlyErrorMessage(l10n, error));
              }
            }
          },
          child: LayoutBuilder(
            builder: (context, constraints) => ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppSpacing.dashboard(constraints.maxWidth),
              children: <Widget>[
                PageIntro(
                  title: name,
                  subtitle: l10n.porterHome_rolePorter,
                  trailing: LabeledIconButton(
                    icon: const Icon(Icons.notifications_none_rounded),
                    label: l10n.navAlerts,
                    badgeCount: unread,
                    onPressed: () => context.push('/notifications'),
                  ),
                ),
                const SizedBox(height: 20),
                if (freight.hasError) ...<Widget>[
                  InfoBanner(
                    title: l10n.porterHome_liveDataUnavailable,
                    message: friendlyErrorMessage(l10n, freight.error!),
                    tone: BannerTone.error,
                    icon: Icons.cloud_off_outlined,
                    actionLabel: l10n.retry,
                    onAction: () =>
                        ref.read(freightProvider.notifier).refresh(),
                  ),
                  const SizedBox(height: 16),
                ],
                FilledButton.icon(
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.porterHome_startNewTrip),
                  onPressed: () => context.push('/porter/journey-setup'),
                ),
                const SizedBox(height: 12),
                DashboardMetrics(
                  items: [
                    (
                      label: l10n.porterHome_earningsToday,
                      value: formatRupees(metrics.todayEarnings),
                    ),
                    (
                      label: l10n.porterHome_completedTrips,
                      value: '${metrics.completedTrips}',
                    ),
                    (
                      label: l10n.porterHome_utilisation,
                      value: '${metrics.utilisation}%',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SectionHeader(
                  title: l10n.porterHome_upcomingTrips,
                  actionLabel: l10n.porterHome_viewAll,
                  onAction: () => context.go('/porter/trips'),
                ),
                const SizedBox(height: 8),
                if (upcomingTrips.isNotEmpty)
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    child: Column(
                      children: <Widget>[
                        for (final (index, trip) in upcomingTrips.indexed) ...[
                          if (index > 0) const Divider(height: 1),
                          ActionTile(
                            icon: Icons.route_outlined,
                            title: formatTripRouteTitle(l10n, trip.stops),
                            subtitle: localizedTripStatus(l10n, trip.status),
                            onTap: () =>
                                context.push('/porter/trips/${trip.id}'),
                          ),
                        ],
                      ],
                    ),
                  )
                else if (freight.isLoading)
                  const LinearProgressIndicator()
                else if (!freight.hasError)
                  EmptyState(
                    icon: Icons.schedule_outlined,
                    title: l10n.porterHome_noUpcomingTrips,
                    message: l10n.porterHome_noUpcomingTripsMessage,
                    compact: true,
                  ),
                const SizedBox(height: 24),
                AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: Column(
                    children: <Widget>[
                      ActionTile(
                        icon: Icons.swap_horiz_rounded,
                        title: l10n.porterHome_returnLoads,
                        onTap: () => context.push('/porter/return-loads'),
                      ),
                      const Divider(height: 1),
                      ActionTile(
                        icon: Icons.account_balance_wallet_outlined,
                        title: l10n.navEarnings,
                        onTap: () => context.push('/porter/earnings'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
