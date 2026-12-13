import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/error_mapper.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/utils/formatters.dart';
import '../../l10n/l10n.dart';
import '../../models/freight_state.dart';
import '../../models/user_model.dart';
import '../../providers/freight_provider.dart';
import '../../providers/requester_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/pickers.dart';

class RequesterHomeScreen extends ConsumerWidget {
  const RequesterHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final UserModel requester = ref.watch(currentRequesterProvider);
    ref.watch(requesterShipmentStatusSyncProvider);
    final freight = ref.watch(freightProvider);
    final List<ShipmentModel> shipments =
        freight.valueOrNull?.shipments ?? const [];
    final ShipmentModel? featuredShipment =
        shipments
            .where((shipment) => shipment.statusEnum.isActive)
            .firstOrNull ??
        shipments.firstOrNull;
    final ({int active, int completed, int saved}) metrics = _calculateMetrics(
      shipments,
    );
    final int unread = ref.watch(requesterUnreadProvider);
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            try {
              await ref.read(freightProvider.notifier).refresh();
              if (context.mounted) {
                showAppSnackBar(context, l10n.reqHome_dashboardRefreshed);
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
                  title: requester.name,
                  subtitle: l10n.reqHome_requester,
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
                    title: l10n.reqHome_liveDataUnavailable,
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
                  label: Text(l10n.reqHome_postFreightRequest),
                  onPressed: () => context.push('/requester/post'),
                ),
                const SizedBox(height: 12),
                DashboardMetrics(
                  items: [
                    (
                      label: l10n.reqHome_activeShipments,
                      value: '${metrics.active}',
                    ),
                    (
                      label: l10n.reqHome_delivered,
                      value: '${metrics.completed}',
                    ),
                    (
                      label: l10n.reqHome_saved,
                      value: formatCompactRupees(metrics.saved),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SectionHeader(
                  title: l10n.reqHome_yourShipments,
                  actionLabel: l10n.navRequests,
                  onAction: () => context.go('/requester/requests'),
                ),
                const SizedBox(height: 8),
                if (featuredShipment != null)
                  AppCard(
                    child: ActionTile(
                      icon: Icons.inventory_2_outlined,
                      title: featuredShipment.goodsType,
                      subtitle:
                          '${featuredShipment.pickupLocation} → ${featuredShipment.destination}',
                      onTap: () => context.push(
                        '/requester/request/${featuredShipment.id}',
                      ),
                      trailing: SoftChip(
                        label: shipmentStatusLabel(
                          l10n,
                          featuredShipment.status,
                        ),
                        dense: true,
                      ),
                    ),
                  )
                else if (freight.isLoading)
                  const LinearProgressIndicator()
                else if (!freight.hasError)
                  EmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: l10n.reqHome_noShipmentsYet,
                    message: l10n.reqHome_shipmentsAppearHere,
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
                        icon: Icons.receipt_long_outlined,
                        title: l10n.reqHome_priceBreakdown,
                        onTap: () {
                          if (shipments.isEmpty) {
                            showAppSnackBar(
                              context,
                              l10n.reqHome_postShipmentForBreakdown,
                              icon: Icons.info_outline_rounded,
                            );
                            return;
                          }
                          context.push(
                            '/requester/price/${shipments.first.id}',
                          );
                        },
                      ),
                      const Divider(height: 1),
                      ActionTile(
                        icon: Icons.handshake_outlined,
                        title: l10n.reqHome_findTransporters,
                        onTap: () {
                          final ShipmentModel? openShipment = shipments
                              .where(
                                (shipment) =>
                                    shipment.statusEnum ==
                                    ShipmentStatus.proposed,
                              )
                              .firstOrNull;
                          if (openShipment == null) {
                            showAppSnackBar(
                              context,
                              l10n.reqHome_allHaveTransporters,
                              icon: Icons.info_outline_rounded,
                            );
                            return;
                          }
                          context.push('/requester/matches/${openShipment.id}');
                        },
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

  ({int active, int completed, int saved}) _calculateMetrics(
    List<ShipmentModel> shipments,
  ) {
    int active = 0;
    int completed = 0;
    int saved = 0;

    for (final ShipmentModel shipment in shipments) {
      if (shipment.statusEnum.isActive) {
        active++;
      }
      if (shipment.statusEnum == ShipmentStatus.delivered) {
        completed++;
      }
      if (shipment.quantityKg > 0) {
        saved += (shipment.quantityKg * 10).round();
      }
    }

    return (active: active, completed: completed, saved: saved);
  }
}
