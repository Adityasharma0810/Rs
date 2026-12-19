import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/phone_actions.dart';
import '../../core/utils/trip_route_helper.dart';
import '../../core/api/error_mapper.dart';
import '../../l10n/l10n.dart';
import '../../models/app_location.dart';
import '../../models/freight_state.dart';
import '../../providers/freight_provider.dart';
import '../../providers/porter_provider.dart';
import '../../providers/requester_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/freight_share.dart';
import '../../widgets/trip_handoff.dart';
import '../../widgets/pickers.dart';
import '../../widgets/route_map.dart';
import '../../widgets/timeline.dart';

class TrackingScreen extends ConsumerStatefulWidget {
  const TrackingScreen({super.key, required this.requestId});

  final String requestId;

  @override
  ConsumerState<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends ConsumerState<TrackingScreen> {
  Future<void> _refreshTracking() async {
    try {
      await ref.read(freightProvider.notifier).refresh();
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, friendlyErrorMessage(context.l10n, error));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.watch(requesterShipmentStatusSyncProvider);
    final ShipmentModel? shipment = ref.watch(
      requesterRequestByIdProvider(widget.requestId),
    );
    if (shipment == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.reqDetail_liveTracking)),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ErrorState(
            title: l10n.reqDetail_shipmentNotFoundTitle,
            message: l10n.reqDetail_shipmentNotTrackable,
            onRetry: () => context.go('/requester/requests'),
          ),
        ),
      );
    }

    final AppLocation pickup = AppLocation.fromCoordinates(
      name: shipment.pickupLocation,
      lat: shipment.pickupLatitude,
      lng: shipment.pickupLongitude,
    );
    final AppLocation delivery = AppLocation.fromCoordinates(
      name: shipment.destination,
      lat: shipment.destinationLatitude,
      lng: shipment.destinationLongitude,
    );

    final TextTheme text = Theme.of(context).textTheme;
    final List<AppLocation> route = <AppLocation>[pickup, delivery];
    final ShipmentStatus status = shipment.statusEnum;
    final bool pickedUp =
        status == ShipmentStatus.in_transit ||
        status == ShipmentStatus.delivered;
    final bool inTransit = pickedUp;
    final bool delivered = status == ShipmentStatus.delivered;
    final String statusMessage = switch (status) {
      ShipmentStatus.pending ||
      ShipmentStatus.proposed => l10n.reqDetail_shipmentNotTrackable,
      ShipmentStatus.booked => l10n.reqDetail_timelinePickupScheduled,
      ShipmentStatus.in_transit => l10n.porterHome_noLiveTracking,
      ShipmentStatus.delivered => l10n.reqDetail_deliveredBannerMessage,
      ShipmentStatus.cancelled => l10n.reqDetail_shipmentCancelled,
      _ => l10n.reqDetail_shipmentNotTrackable,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reqDetail_liveTracking),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.reqDetail_requestDetails,
            onPressed: () => context.push('/requester/request/${shipment.id}'),
            icon: const Icon(Icons.open_in_new_rounded, size: 19),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: <Widget>[
          ShipmentCode(shipment),
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      shipment.goodsType,
                      style: text.headlineSmall?.copyWith(fontSize: 21),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${localizeLocationName(l10n, shipment.pickupLocation)} → ${localizeLocationName(l10n, shipment.destination)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SoftChip(
                label: shipment.statusEnum == ShipmentStatus.booked
                    ? shipmentStatusLabel(l10n, shipment.status)
                    : requestStatusFromApi(shipment.status)
                          .localizedLabel(l10n),
                dense: true,
                foreground: delivered
                    ? AppColors.success
                    : AppColors.textSecondary,
                background: delivered
                    ? AppColors.successLight
                    : AppColors.softGrey,
              ),
            ],
          ),
          const SizedBox(height: 14),
          RouteMap(
            route: route,
            height: 258,
            progress: delivered ? 1 : null,
            markers: <RouteMarker>[
              RouteMarker(
                location: pickup,
                kind: RouteMarkerKind.start,
                label: pickup.town,
              ),
              RouteMarker(
                location: delivery,
                kind: RouteMarkerKind.end,
                label: delivery.town,
              ),
            ],
            showLegend: false,
          ),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(
                  delivered
                      ? Icons.check_circle_outline_rounded
                      : Icons.info_outline_rounded,
                  color: delivered ? AppColors.success : AppColors.secondary,
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(statusMessage, style: text.bodyMedium)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _refreshTracking,
                  icon: const Icon(Icons.refresh_rounded, size: 17),
                  label: Text(l10n.retry),
                ),
              ),
              if (hasValidPhone(
                ref.watch(nearbyPortersProvider).firstOrNull?.phone,
              )) ...<Widget>[
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => launchPhoneCall(
                      context,
                      ref.read(nearbyPortersProvider).first.phone,
                    ),
                    icon: const Icon(Icons.call_outlined, size: 16),
                    label: Text(l10n.phone_callDriver),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.local_shipping_outlined,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(l10n.reqDetail_tripDetails, style: text.titleSmall),
                  ],
                ),
                const SizedBox(height: 8),
                DetailRow(
                  label: l10n.reqDetail_goods,
                  value: shipment.goodsType,
                  icon: Icons.inventory_2_outlined,
                ),
                DetailRow(
                  label: l10n.reqDetail_route,
                  value: '${pickup.town} → ${delivery.town}',
                  icon: Icons.route_outlined,
                ),
                DetailRow(
                  label: l10n.reqDetail_pickupTime,
                  value: shipment.pickupTime,
                  icon: Icons.event_outlined,
                ),
                DetailRow(
                  label: l10n.reqDetail_deliveryDeadline,
                  value: shipment.deliveryDeadline,
                  icon: Icons.timer_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.timeline_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(l10n.reqDetail_checkpoints, style: text.titleSmall),
                  ],
                ),
                const SizedBox(height: 12),
                TimelineList(
                  entries: <TimelineEntry>[
                    TimelineEntry(
                      title: l10n.reqDetail_timelineRequestPublished,
                      subtitle: l10n.reqDetail_timelineShipperPosted,
                      meta: l10n.done,
                      tone: TimelineTone.success,
                      completed: true,
                    ),
                    TimelineEntry(
                      title: l10n.reqDetail_timelineCargoPickedUp,
                      subtitle: pickedUp
                          ? l10n.reqDetail_timelineBeingTransported
                          : l10n.reqDetail_shipmentNotTrackable,
                      meta: pickedUp ? l10n.done : l10n.reqDetail_next,
                      tone: pickedUp
                          ? TimelineTone.success
                          : TimelineTone.muted,
                      completed: pickedUp,
                    ),
                    TimelineEntry(
                      title: l10n.reqDetail_timelineInTransit,
                      subtitle: inTransit
                          ? l10n.reqDetail_timelineBeingTransported
                          : l10n.reqDetail_timelinePickupScheduled,
                      meta: inTransit ? l10n.done : l10n.reqDetail_next,
                      tone: inTransit
                          ? TimelineTone.secondary
                          : TimelineTone.muted,
                      completed: inTransit,
                    ),
                    TimelineEntry(
                      title: l10n.reqDetail_delivered,
                      subtitle: delivered
                          ? l10n.reqDetail_timelineTransportedSuccessfully
                          : l10n.reqDetail_pendingDeadline(
                              shipment.deliveryDeadline,
                            ),
                      meta: delivered ? l10n.done : l10n.reqDetail_next,
                      tone: delivered
                          ? TimelineTone.success
                          : TimelineTone.muted,
                      completed: delivered,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: delivered
                      ? () => showDeliveryReceipt(context, shipment)
                      : () => shareOnWhatsApp(
                          context,
                          message: l10n.phone_whatsappLoadMessage(
                            shipment.id,
                            shipment.goodsType,
                            shipment.quantityKg.round(),
                            shipment.pickupLocation,
                            shipment.destination,
                          ),
                        ),
                  icon: const Icon(Icons.share_outlined, size: 17),
                  label: Text(
                    delivered
                        ? l10n.reqDetail_viewReceipt
                        : l10n.phone_shareWhatsApp,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _reportIssue(shipment),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error),
                  ),
                  icon: const Icon(Icons.report_outlined, size: 17),
                  label: Text(l10n.reqDetail_reportIssue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          InfoBanner(
            title: l10n.reqDetail_liveTracking,
            message: l10n.porterHome_noLiveTracking,
            tone: BannerTone.neutral,
            icon: Icons.info_outline_rounded,
          ),
        ],
      ),
    );
  }

  Future<void> _reportIssue(ShipmentModel shipment) async {
    final l10n = context.l10n;
    final String? issue = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (BuildContext sheetContext) {
        final List<MapEntry<IconData, String>> issues =
            <MapEntry<IconData, String>>[
              MapEntry<IconData, String>(
                Icons.schedule_rounded,
                l10n.reqDetail_issueDriverDelayed,
              ),
              MapEntry<IconData, String>(
                Icons.location_off_outlined,
                l10n.reqDetail_issueOffRoute,
              ),
              MapEntry<IconData, String>(
                Icons.inventory_2_outlined,
                l10n.reqDetail_issueCargoDamaged,
              ),
              MapEntry<IconData, String>(
                Icons.call_outlined,
                l10n.reqDetail_issueCannotReachDriver,
              ),
              MapEntry<IconData, String>(
                Icons.more_horiz_rounded,
                l10n.reqDetail_issueOther,
              ),
            ];
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.reqDetail_reportAnIssue,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.reqDetail_reportIssueDemoMessage,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              ...issues.map(
                (MapEntry<IconData, String> issue) => ListTile(
                  onTap: () => Navigator.of(sheetContext).pop(issue.value),
                  leading: Icon(issue.key, color: AppColors.textSecondary),
                  title: Text(issue.value),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
    if (issue == null || !mounted) return;
    showAppSnackBar(
      context,
      l10n.reqDetail_issueNoted(issue, shipment.id),
      icon: Icons.check_circle_outline_rounded,
    );
  }
}
