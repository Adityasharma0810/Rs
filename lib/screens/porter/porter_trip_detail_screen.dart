import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/phone_actions.dart';
import '../../core/utils/trip_route_helper.dart';
import '../../core/api/error_mapper.dart';
import '../../data/repositories/optimization_api_repository.dart';
import '../../l10n/l10n.dart';
import '../../models/app_location.dart';
import '../../models/trip_model.dart';
import '../../providers/freight_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/freight_share.dart';
import '../../widgets/trip_handoff.dart';
import '../../providers/porter_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/pickers.dart';
import '../../widgets/route_map.dart';
import '../../widgets/timeline.dart';
import 'return_journey_tab.dart';

final _tripProposalDetailProvider = FutureProvider.autoDispose
    .family<TripProposalDetail, String>(
      (ref, tripId) =>
          ref.watch(freightProvider.notifier).getProposalDetail(tripId),
    );

class PorterTripDetailScreen extends ConsumerWidget {
  const PorterTripDetailScreen({super.key, required this.tripId});

  final String tripId;

  List<AppLocation> _route(Trip trip) {
    final List<AppLocation> route = <AppLocation>[];
    for (final AppLocation location in <AppLocation>[
      trip.start,
      ...trip.stops
          .where((TripStop stop) => !stop.isReturnLeg)
          .map((TripStop stop) => stop.location),
      trip.end,
    ]) {
      if (route.isEmpty || route.last.id != location.id) route.add(location);
    }
    return route;
  }

  Future<void> _heal(BuildContext context, WidgetRef ref, Trip trip) async {
    final l10n = context.l10n;
    final Trip? healed;
    try {
      healed = await ref.read(freightProvider.notifier).selfHealTrip(trip.id);
    } catch (error) {
      if (context.mounted) {
        showAppSnackBar(
          context,
          friendlyErrorMessage(l10n, error),
          icon: Icons.error_outline_rounded,
          iconColor: AppColors.error,
        );
      }
      return;
    }
    if (!context.mounted) return;
    if (healed == null) {
      showAppSnackBar(
        context,
        l10n.tripDetail_cannotReoptimise,
        icon: Icons.error_outline_rounded,
        iconColor: AppColors.error,
      );
      return;
    }
    showAppSnackBar(
      context,
      l10n.tripDetail_stopsResequenced(formatDuration(healed.durationMin)),
      icon: Icons.healing_rounded,
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref, Trip trip) async {
    final l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.tripDetail_cancelConfirmTitle(
        tripRouteTitleFromTrip(l10n, trip),
      ),
      message: l10n.tripDetail_cancelConfirmMessage,
      confirmLabel: l10n.tripDetail_cancelTrip,
      cancelLabel: l10n.tripDetail_keepTrip,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(freightProvider.notifier).cancelTrip(trip.id);
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        l10n.tripDetail_tripCancelled,
        icon: Icons.cancel_outlined,
      );
      context.pop();
    } catch (error) {
      if (context.mounted) {
        showAppSnackBar(context, friendlyErrorMessage(l10n, error));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final Trip? trip = ref.watch(porterTripByIdProvider(tripId));
    if (trip == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.dev_tripDetails)),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ErrorState(
            title: l10n.dev_tripNotFound,
            message: l10n.tripDetail_tripNotFoundMsg,
            onRetry: () => context.go('/porter/trips'),
          ),
        ),
      );
    }
    final TextTheme text = Theme.of(context).textTheme;
    final bool active = trip.status.isActive;
    final record = ref.watch(freightProvider).valueOrNull?.tripById(tripId);
    final driver = ref.watch(authControllerProvider).valueOrNull;
    final List<AppLocation> route = _route(trip);
    final AsyncValue<TripProposalDetail> cargoDetail = ref.watch(
      _tripProposalDetailProvider(tripId),
    );
    final List<RouteMarker> markers = <RouteMarker>[
      for (final TripStop stop in trip.stops.where(
        (TripStop stop) => !stop.isReturnLeg,
      ))
        RouteMarker(
          location: stop.location,
          kind: switch (stop.type) {
            StopType.start => RouteMarkerKind.start,
            StopType.pickup => RouteMarkerKind.pickup,
            StopType.delivery => RouteMarkerKind.delivery,
            StopType.end => RouteMarkerKind.end,
          },
          code: 'S${stop.sequence}',
          label: stop.location.town,
        ),
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            tripRouteTitleFromTrip(l10n, trip),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          bottom: TabBar(
            tabs: <Widget>[
              Tab(text: l10n.tripDetail_outboundTab),
              Tab(text: l10n.tripDetail_returnJourneyTab),
            ],
          ),
          actions: <Widget>[
            IconButton(
              tooltip: l10n.tripDetail_copyTripId,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: trip.id));
                showAppSnackBar(context, l10n.tripDetail_copied(trip.id));
              },
              icon: const Icon(Icons.copy_rounded, size: 19),
            ),
            PopupMenuButton<String>(
              tooltip: l10n.tripDetail_tripActions,
              icon: const Icon(Icons.more_vert_rounded),
              onSelected: (String value) {
                switch (value) {
                  case 'route':
                    context.push('/porter/route-control/${trip.id}');
                  case 'deviation':
                    context.push('/porter/deviation/${trip.id}');
                  case 'cancel':
                    _cancel(context, ref, trip);
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                if (active)
                  PopupMenuItem<String>(
                    value: 'route',
                    child: Text(l10n.tripDetail_routeControl),
                  ),
                if (active)
                  PopupMenuItem<String>(
                    value: 'deviation',
                    child: Text(l10n.tripDetail_reportRouteIssue),
                  ),
                if (active)
                  PopupMenuItem<String>(
                    value: 'cancel',
                    child: Text(
                      l10n.tripDetail_cancelTrip,
                      style: const TextStyle(color: AppColors.error),
                    ),
                  ),
              ],
            ),
          ],
        ),
        body: TabBarView(
          children: <Widget>[
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${trip.start.town} → ${trip.end.town}',
                            style: text.headlineSmall?.copyWith(fontSize: 21),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            l10n.tripDetail_vehicleCargoSummary(
                              trip.vehicleLabel,
                              trip.vehicleNumber,
                              trip.cargoCount,
                            ),
                            style: text.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SoftChip(
                      label: trip.status.label,
                      dense: true,
                      icon: trip.status == TripStatus.completed
                          ? Icons.check_circle_outline_rounded
                          : Icons.local_shipping_outlined,
                      foreground: trip.status == TripStatus.cancelled
                          ? AppColors.error
                          : trip.status == TripStatus.completed
                          ? AppColors.success
                          : AppColors.primary,
                      background: trip.status == TripStatus.cancelled
                          ? AppColors.errorLight
                          : trip.status == TripStatus.completed
                          ? AppColors.successLight
                          : AppColors.softGreen,
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                if (record != null && (record.status == 'accepted' || record.status == 'in_transit')) ...[
                  TripProgressButton(record),
                  if (driver != null)
                    OutlinedButton.icon(
                      onPressed: () => showDriverShare(context, trip, driver),
                      icon: const Icon(Icons.contact_phone_outlined),
                      label: Text(l10n.driverShare),
                    ),
                  const SizedBox(height: 8),
                ],
                RouteMap(
                  route: route,
                  markers: markers,
                  height: 205,
                  progress: trip.status == TripStatus.inProgress ? 0.42 : null,
                ),
                const SizedBox(height: 12),
                AppCard(
                  padding: const EdgeInsets.all(15),
                  elevated: false,
                  child: RouteSummaryBar(
                    from: trip.start,
                    to: trip.end,
                    distanceKm: trip.distanceKm,
                    durationMin: trip.durationMin,
                  ),
                ),
                const SizedBox(height: 10),
                AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  elevated: false,
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: trip.id));
                    showAppSnackBar(context, l10n.tripDetail_copied(trip.id));
                  },
                  child: DetailRow(
                    label: l10n.tripDetail_tripIdLabel,
                    value: trip.id,
                    icon: Icons.tag_rounded,
                  ),
                ),
                if (trip.needsReoptimisation) ...<Widget>[
                  const SizedBox(height: 10),
                  InfoBanner(
                    title: l10n.tripDetail_needsUpdateTitle,
                    message: l10n.tripDetail_needsUpdateMessage,
                    tone: BannerTone.warning,
                    icon: Icons.healing_rounded,
                    actionLabel: l10n.tripDetail_updateNow,
                    onAction: () => _heal(context, ref, trip),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: StatTile(
                        label: l10n.porterHome_earnings,
                        value: formatCompactRupees(trip.displayEarnings),
                        icon: Icons.currency_rupee_rounded,
                        helper: l10n.tripDetail_estimated,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: StatTile(
                        label: l10n.tripDetail_distance,
                        value: '${trip.distanceKm.round()} km',
                        icon: Icons.straighten_rounded,
                        accent: AppColors.secondary,
                        background: AppColors.softBlue,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: StatTile(
                        label: l10n.tripDetail_cargo,
                        value: '${trip.cargoCount}',
                        icon: Icons.inventory_2_outlined,
                        accent: AppColors.success,
                        background: AppColors.successLight,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppCard(
                  padding: const EdgeInsets.all(15),
                  elevated: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.speed_rounded,
                            size: 18,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              l10n.tripDetail_vehicleFill,
                              style: text.titleSmall?.copyWith(fontSize: 13.5),
                            ),
                          ),
                          Text(
                            trip.vehicleNumber,
                            style: text.labelSmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      MetricBar(
                        label: l10n.tripDetail_weightUsed,
                        valueLabel:
                            '${formatWeight(trip.totalWeightKg)} / ${formatWeight(trip.capacityKg)}',
                        fraction: trip.weightUtilisation,
                        helper: l10n.tripDetail_weightCapacityHelper(
                          (trip.weightUtilisation * 100).round(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      MetricBar(
                        label: l10n.tripDetail_volumeUsed,
                        valueLabel:
                            '${formatVolume(trip.totalVolumeM3)} / ${formatVolume(trip.capacityM3)}',
                        fraction: trip.volumeUtilisation,
                        color: AppColors.secondary,
                        helper: l10n.tripDetail_volumeCapacityHelper(
                          (trip.volumeUtilisation * 100).round(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.tripDetail_departureLine(
                          formatDateTime(trip.departure),
                          formatDuration(trip.durationMin),
                        ),
                        style: text.labelSmall?.copyWith(
                          color: AppColors.textMuted,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SectionHeader(
                  title: l10n.tripDetail_stopSequence,
                  subtitle: l10n.tripDetail_stopSequenceSubtitle,
                ),
                const SizedBox(height: 9),
                AppCard(
                  padding: const EdgeInsets.all(15),
                  elevated: false,
                  child: TimelineList(
                    dense: true,
                    entries: <TimelineEntry>[
                      for (final TripStop stop in trip.stops.where(
                        (TripStop stop) => !stop.isReturnLeg,
                      ))
                        TimelineEntry(
                          title: stop.label,
                          subtitle: stop.cargoName,
                          meta: stop.scheduledAt == null
                              ? l10n.tripDetail_scheduledStop
                              : formatDateTime(stop.scheduledAt!),
                          tone: stop.type == StopType.pickup
                              ? TimelineTone.primary
                              : stop.type == StopType.delivery
                              ? TimelineTone.secondary
                              : TimelineTone.muted,
                          completed: stop.completed,
                          trailing: SoftChip(
                            label: 'S${stop.sequence}',
                            dense: true,
                            foreground: AppColors.textSecondary,
                            background: AppColors.softGrey,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SectionHeader(
                  title: l10n.tripDetail_cargoOnTrip,
                  subtitle: l10n.tripDetail_cargoListSubtitle,
                ),
                const SizedBox(height: 9),
                cargoDetail.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (Object error, StackTrace _) => InfoBanner(
                    title: l10n.errorGeneric,
                    message: friendlyErrorMessage(l10n, error),
                    tone: BannerTone.error,
                    actionLabel: l10n.retry,
                    onAction: () =>
                        ref.invalidate(_tripProposalDetailProvider(tripId)),
                  ),
                  data: (TripProposalDetail detail) {
                    final List<ProposalShipment> outboundShipments = detail
                        .shipments
                        .where(
                          (ProposalShipment shipment) => !shipment.isReturnLeg,
                        )
                        .toList();
                    return outboundShipments.isEmpty
                        ? EmptyState(
                            icon: Icons.inventory_2_outlined,
                            title: l10n.tripDetail_noCargoAttached,
                            message: l10n.tripDetail_noCargoAttachedMsg,
                            compact: true,
                          )
                        : TripCargoList(shipments: outboundShipments);
                  },
                ),
                if (trip.notes.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 12),
                  AppCard(
                    padding: const EdgeInsets.all(14),
                    color: AppColors.softCream,
                    borderColor: const Color(0xFFF0E7D2),
                    elevated: false,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Icon(
                          Icons.notes_rounded,
                          size: 18,
                          color: Color(0xFFA66B10),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            trip.notes,
                            style: text.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => shareOnWhatsApp(
                    context,
                    message: l10n.phone_whatsappTripMessage(
                      trip.id,
                      trip.start.localizedName(l10n),
                      trip.end.localizedName(l10n),
                      trip.distanceKm.round(),
                    ),
                  ),
                  icon: const Icon(Icons.share_outlined, size: 18),
                  label: Text(l10n.phone_shareWhatsApp),
                ),
                const SizedBox(height: 8),
                if (active) ...<Widget>[
                  FilledButton.icon(
                    onPressed: () =>
                        context.push('/porter/route-control/${trip.id}'),
                    icon: const Icon(Icons.alt_route_rounded, size: 19),
                    label: Text(l10n.tripDetail_openRouteControl),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () =>
                        context.push('/porter/deviation/${trip.id}'),
                    icon: const Icon(Icons.warning_amber_rounded, size: 17),
                    label: Text(l10n.tripDetail_routeChange),
                  ),
                  if (trip.needsReoptimisation) ...<Widget>[
                    const SizedBox(height: 8),
                    FilledButton.tonalIcon(
                      onPressed: () => _heal(context, ref, trip),
                      icon: const Icon(Icons.healing_rounded, size: 18),
                      label: Text(l10n.tripDetail_updateRemainingStops),
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => _cancel(context, ref, trip),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.error,
                    ),
                    child: Text(l10n.tripDetail_cancelThisTrip),
                  ),
                ],
                const SizedBox(height: 8),
              ],
            ),
            ReturnJourneyTab(tripId: trip.id),
          ],
        ),
      ),
    );
  }
}

class TripCargoList extends StatelessWidget {
  const TripCargoList({super.key, required this.shipments});

  final List<ProposalShipment> shipments;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Column(
      children: <Widget>[
        for (final ProposalShipment shipment in shipments)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AppCard(
              key: ValueKey<String>(shipment.shipmentId),
              padding: const EdgeInsets.all(13),
              elevated: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.inventory_2_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(shipment.goodsType, style: text.titleSmall),
                      ),
                      Text(
                        formatWeight(shipment.quantityKg),
                        style: text.labelMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${shipment.pickupLocation} → ${shipment.destination}',
                    style: text.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
