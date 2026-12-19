import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/phone_actions.dart';
import '../../core/api/error_mapper.dart';
import '../../l10n/l10n.dart';
import '../../models/app_location.dart';
import '../../models/freight_request_model.dart';
import '../../models/freight_state.dart';
import '../../models/porter_model.dart';
import '../../providers/freight_provider.dart';
import '../../providers/porter_provider.dart';
import '../../providers/requester_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/freight_share.dart';
import '../../widgets/trip_handoff.dart';
import '../../widgets/pickers.dart';
import '../../widgets/route_map.dart';
import '../../widgets/timeline.dart';

class RequestDetailScreen extends ConsumerWidget {
  const RequestDetailScreen({super.key, required this.requestId});

  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    ref.watch(requesterShipmentStatusSyncProvider);
    final ShipmentModel? shipment = ref
        .watch(freightProvider)
        .valueOrNull
        ?.shipmentById(requestId);
    if (shipment == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.reqDetail_requestDetails)),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ErrorState(
            title: l10n.reqDetail_requestNotFoundTitle,
            message: l10n.reqDetail_requestNotFoundMessage,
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

    final bool canEdit =
        shipment.statusEnum == ShipmentStatus.pending ||
        shipment.statusEnum == ShipmentStatus.proposed;
    final bool canCancel =
        shipment.statusEnum != ShipmentStatus.delivered &&
        shipment.statusEnum != ShipmentStatus.cancelled;
    final bool isCancelled = shipment.statusEnum == ShipmentStatus.cancelled;
    final bool isDelivered = shipment.statusEnum == ShipmentStatus.delivered;
    final bool isActive = shipment.statusEnum.isActive;

    final PriceBreakdown priceBreakdown = PriceBreakdown.illustrative(
      distanceKm: 0,
      weightKg: shipment.quantityKg,
      pooled: false,
    );

    final TextTheme text = Theme.of(context).textTheme;
    final List<PorterModel> porters = ref.watch(nearbyPortersProvider);
    final bool hasDriver =
        shipment.statusEnum.isActive && !shipment.statusEnum.isOpenForPorter;
    final String? driverPhone = hasDriver && porters.isNotEmpty
        ? (hasValidPhone(porters.first.phone) ? porters.first.phone : null)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(shipment.id),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.reqDetail_copyRequestId,
            onPressed: () {
              Clipboard.setData(ClipboardData(text: shipment.id));
              showAppSnackBar(
                context,
                l10n.reqDetail_copiedToClipboard(shipment.id),
              );
            },
            icon: const Icon(Icons.copy_rounded, size: 19),
          ),
          PopupMenuButton<String>(
            tooltip: l10n.reqDetail_requestActions,
            icon: const Icon(Icons.more_vert_rounded),
            onSelected: (String value) {
              switch (value) {
                case 'edit':
                  context.push('/requester/request/${shipment.id}/edit');
                case 'price':
                  context.push('/requester/price/${shipment.id}');
                case 'cancel':
                  _cancel(context, ref, shipment);
                case 'matches':
                  context.push('/requester/matches/${shipment.id}');
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              if (canEdit)
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Text(l10n.reqDetail_editRequest),
                ),
              PopupMenuItem<String>(
                value: 'price',
                child: Text(l10n.reqDetail_priceBreakdown),
              ),
              if (shipment.statusEnum.isOpenForPorter)
                PopupMenuItem<String>(
                  value: 'matches',
                  child: Text(l10n.reqDetail_findTransporters),
                ),
              if (canCancel)
                PopupMenuItem<String>(
                  value: 'cancel',
                  child: Text(
                    l10n.reqDetail_cancelRequest,
                    style: TextStyle(color: AppColors.error),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: <Widget>[
          ShipmentCode(shipment),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      shipment.goodsType,
                      style: text.headlineSmall?.copyWith(fontSize: 22),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.reqDetail_postedBy(
                        shipment.shipperId,
                        shipment.createdAt != null
                            ? relativeTime(
                                DateTime.tryParse(shipment.createdAt!) ??
                                    DateTime.now(),
                              )
                            : l10n.reqDetail_recently,
                      ),
                      style: text.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SoftChip(
                label: shipmentStatusLabel(l10n, shipment.status),
                dense: false,
                foreground: isActive
                    ? AppColors.primary
                    : AppColors.textSecondary,
                background: isActive ? AppColors.softGreen : AppColors.softGrey,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: <Widget>[
              if (shipment.urgency != null)
                SoftChip(
                  label: shipment.urgency!,
                  icon: Icons.priority_high_rounded,
                  dense: true,
                  foreground: AppColors.textSecondary,
                  background: AppColors.softGrey,
                ),
              if (shipment.isPerishable == true)
                SoftChip(
                  label: l10n.reqDetail_perishable,
                  icon: Icons.eco_outlined,
                  dense: true,
                  foreground: AppColors.success,
                  background: AppColors.successLight,
                ),
              SoftChip(
                label: l10n.reqDetail_weightKg(exactKg(shipment.quantityKg)),
                icon: Icons.scale_outlined,
                dense: true,
                foreground: AppColors.textSecondary,
                background: AppColors.softGrey,
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (isCancelled)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InfoBanner(
                title: l10n.reqDetail_cancelledBannerTitle,
                message: l10n.reqDetail_cancelledBannerMessage,
                tone: BannerTone.error,
                icon: Icons.block_rounded,
              ),
            ),
          if (isDelivered)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InfoBanner(
                title: l10n.reqDetail_delivered,
                message: l10n.reqDetail_deliveredBannerMessage,
                actionLabel: l10n.reqDetail_viewReceipt,
                onAction: () => showDeliveryReceipt(context, shipment),
                tone: BannerTone.success,
                icon: Icons.check_circle_outline_rounded,
              ),
            ),
          AppCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: <Widget>[
                RouteMap(
                  route: <AppLocation>[pickup, delivery],
                  height: 150,
                  showLegend: false,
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
                ),
                const SizedBox(height: 10),
                RouteSummaryBar(
                  from: pickup,
                  to: delivery,
                  distanceKm: 0,
                  durationMin: 0,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _DetailSection(
            title: l10n.reqDetail_shipmentTimeline,
            icon: Icons.timeline_rounded,
            child: _StatusTimeline(shipment: shipment),
          ),
          const SizedBox(height: 10),
          _DetailSection(
            title: l10n.reqDetail_cargoDetails,
            icon: Icons.inventory_2_outlined,
            child: Column(
              children: <Widget>[
                DetailRow(
                  label: l10n.reqDetail_goodsType,
                  value: shipment.goodsType,
                  icon: Icons.category_outlined,
                ),
                DetailRow(
                  label: l10n.reqDetail_weight,
                  value: l10n.reqDetail_weightKg(exactKg(shipment.quantityKg)),
                  icon: Icons.scale_outlined,
                ),
                if (shipment.urgency != null)
                  DetailRow(
                    label: l10n.reqDetail_urgency,
                    value: shipment.urgency!,
                    icon: Icons.priority_high_rounded,
                  ),
                if (shipment.vehiclePreference != null)
                  DetailRow(
                    label: l10n.reqDetail_vehiclePreference,
                    value: shipment.vehiclePreference!,
                    icon: Icons.local_shipping_outlined,
                  ),
                if (shipment.additionalNotes != null &&
                    shipment.additionalNotes!.isNotEmpty)
                  DetailRow(
                    label: l10n.reqDetail_notes,
                    value: shipment.additionalNotes!,
                    icon: Icons.notes_rounded,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _DetailSection(
            title: l10n.reqDetail_pickupAndDelivery,
            icon: Icons.route_outlined,
            child: Column(
              children: <Widget>[
                DetailRow(
                  label: l10n.reqDetail_pickup,
                  value: shipment.pickupLocation,
                  icon: Icons.trip_origin_rounded,
                ),
                DetailRow(
                  label: l10n.reqDetail_destination,
                  value: shipment.destination,
                  icon: Icons.location_on_outlined,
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
                      Icons.receipt_long_outlined,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l10n.reqDetail_priceEstimate,
                        style: text.titleSmall,
                      ),
                    ),
                    Text(
                      formatRupees(priceBreakdown.total),
                      style: text.titleLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.reqDetail_illustrativeEstimate,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 10.5,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.softGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.help_outline_rounded,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          l10n.reqDetail_understandWeightEstimate,
                          style: text.labelSmall?.copyWith(
                            color: AppColors.primary,
                            fontSize: 10.5,
                            height: 1.4,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            context.push('/requester/price/${shipment.id}'),
                        style: TextButton.styleFrom(
                          minimumSize: const Size(0, 28),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        child: Text(
                          l10n.reqDetail_details,
                          style: const TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Actions(
            shipment: shipment,
            driverPhone: driverPhone,
            canEdit: canEdit,
            canCancel: canCancel,
            onEdit: () =>
                context.push('/requester/request/${shipment.id}/edit'),
            onCancel: () => _cancel(context, ref, shipment),
            onMatches: () => context.push('/requester/matches/${shipment.id}'),
            onTrack: () => context.push('/requester/tracking/${shipment.id}'),
          ),
          const SizedBox(height: 12),
          InfoBanner(
            message: l10n.reqDetail_liveDataMessage,
            tone: BannerTone.neutral,
            icon: Icons.cloud_outlined,
            title: l10n.reqDetail_liveDataTitle,
          ),
        ],
      ),
    );
  }

  Future<void> _cancel(
    BuildContext context,
    WidgetRef ref,
    ShipmentModel shipment,
  ) async {
    final l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.reqDetail_cancelDialogTitle(shipment.id),
      message: l10n.reqDetail_cancelDialogMessage,
      confirmLabel: l10n.reqDetail_cancelRequest,
      cancelLabel: l10n.reqDetail_keepRequest,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(freightProvider.notifier).cancelRequest(shipment.id);
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        l10n.reqDetail_shipmentCancelled,
        icon: Icons.check_circle_outline_rounded,
      );
    } catch (error) {
      if (context.mounted) {
        showAppSnackBar(context, friendlyErrorMessage(l10n, error));
      }
    }
  }
}

class _StatusTimeline extends StatelessWidget {
  const _StatusTimeline({required this.shipment});

  final ShipmentModel shipment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ShipmentStatus status = shipment.statusEnum;
    final bool cancelled = status == ShipmentStatus.cancelled;
    final bool delivered = status == ShipmentStatus.delivered;
    final bool inTransit = status == ShipmentStatus.in_transit;
    final bool booked =
        status == ShipmentStatus.booked || inTransit || delivered;

    final List<TimelineEntry> entries = <TimelineEntry>[
      TimelineEntry(
        title: l10n.reqDetail_timelineRequestPublished,
        subtitle: l10n.reqDetail_timelineShipperPosted,
        meta: shipment.createdAt != null
            ? formatDateShort(
                DateTime.tryParse(shipment.createdAt!) ?? DateTime.now(),
              )
            : l10n.done,
        tone: TimelineTone.success,
        completed: true,
      ),
      TimelineEntry(
        title: booked
            ? l10n.reqDetail_timelineTransporterMatched
            : l10n.reqDetail_timelineWaitingForTransporter,
        subtitle: booked
            ? l10n.reqDetail_timelineTransporterAssigned
            : l10n.reqDetail_timelineVisibleToPorters,
        meta: booked ? l10n.done : l10n.reqDetail_open,
        tone: booked ? TimelineTone.primary : TimelineTone.warning,
        completed: booked,
      ),
      TimelineEntry(
        title: inTransit || delivered
            ? l10n.reqDetail_timelineCargoInTransit
            : l10n.reqDetail_timelinePickupScheduled,
        subtitle: inTransit
            ? l10n.reqDetail_timelineBeingTransported
            : delivered
            ? l10n.reqDetail_timelineTransportedSuccessfully
            : l10n.reqDetail_waitingForPickup(shipment.pickupLocation),
        meta: inTransit
            ? l10n.reqDetail_live
            : delivered
            ? l10n.done
            : l10n.reqDetail_next,
        tone: inTransit || delivered
            ? TimelineTone.secondary
            : TimelineTone.muted,
        completed: inTransit || delivered,
      ),
      TimelineEntry(
        title: delivered
            ? l10n.reqDetail_delivered
            : l10n.reqDetail_deliveryDeadline,
        subtitle: delivered
            ? l10n.reqDetail_deliveredTo(shipment.destination)
            : l10n.reqDetail_due(shipment.deliveryDeadline),
        meta: delivered ? l10n.done : l10n.reqDetail_pending,
        tone: delivered ? TimelineTone.success : TimelineTone.muted,
        completed: delivered,
      ),
      if (cancelled)
        TimelineEntry(
          title: l10n.reqDetail_requestCancelled,
          subtitle: l10n.reqDetail_cancelledByRequester,
          meta: l10n.reqDetail_closed,
          tone: TimelineTone.error,
          completed: true,
        ),
    ];
    return TimelineList(entries: entries);
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(title, style: Theme.of(context).textTheme.titleSmall),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.shipment,
    this.driverPhone,
    required this.canEdit,
    required this.canCancel,
    required this.onEdit,
    required this.onCancel,
    required this.onMatches,
    required this.onTrack,
  });

  final ShipmentModel shipment;
  final String? driverPhone;
  final bool canEdit;
  final bool canCancel;
  final VoidCallback onEdit;
  final VoidCallback onCancel;
  final VoidCallback onMatches;
  final VoidCallback onTrack;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final List<Widget> actions = <Widget>[];
    if (canEdit) {
      actions.add(
        OutlinedButton.icon(
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined, size: 17),
          label: Text(l10n.reqDetail_editRequest),
        ),
      );
    }
    if (shipment.statusEnum.isOpenForPorter) {
      actions.add(
        FilledButton.icon(
          onPressed: onMatches,
          icon: const Icon(Icons.handshake_outlined, size: 17),
          label: Text(l10n.reqDetail_findTransporters),
        ),
      );
    }
    if (shipment.statusEnum.isActive) {
      actions.add(
        FilledButton.icon(
          onPressed: onTrack,
          icon: const Icon(Icons.near_me_outlined, size: 17),
          label: Text(l10n.reqDetail_trackShipment),
        ),
      );
    }
    if (shipment.statusEnum == ShipmentStatus.delivered) {
      actions.add(
        FilledButton.icon(
          onPressed: () => showDeliveryReceipt(context, shipment),
          icon: const Icon(Icons.receipt_long_outlined, size: 17),
          label: Text(l10n.reqDetail_viewReceipt),
        ),
      );
    }
    if (hasValidPhone(driverPhone)) {
      actions.add(
        OutlinedButton.icon(
          onPressed: () => launchPhoneCall(context, driverPhone!),
          icon: const Icon(Icons.call_outlined, size: 18),
          label: Text(l10n.phone_callDriver),
        ),
      );
    }
    if (shipment.statusEnum != ShipmentStatus.delivered) {
      actions.add(
        OutlinedButton.icon(
          onPressed: () => shareOnWhatsApp(
            context,
            message: l10n.phone_whatsappLoadMessage(
              shipment.id,
              shipment.goodsType,
              shipment.quantityKg.round(),
              shipment.pickupLocation,
              shipment.destination,
            ),
          ),
          icon: const Icon(Icons.share_outlined, size: 18),
          label: Text(l10n.phone_shareWhatsApp),
        ),
      );
    }
    if (canCancel) {
      actions.add(
        OutlinedButton.icon(
          onPressed: onCancel,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.error,
            side: const BorderSide(color: AppColors.error),
          ),
          icon: const Icon(Icons.close_rounded, size: 17),
          label: Text(l10n.reqDetail_cancelRequest),
        ),
      );
    }
    if (actions.isEmpty) {
      return InfoBanner(
        message: l10n.reqDetail_closedRequestMessage,
        tone: BannerTone.neutral,
        icon: Icons.lock_outline_rounded,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (int i = 0; i < actions.length; i++) ...<Widget>[
          actions[i],
          if (i != actions.length - 1) const SizedBox(height: 8),
        ],
      ],
    );
  }
}
