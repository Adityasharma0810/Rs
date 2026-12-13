import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/repositories/optimization_api_repository.dart';
import '../../models/freight_state.dart';
import '../../providers/freight_provider.dart';
import '../../models/app_location.dart';
import '../../providers/porter_provider.dart';
import '../../widgets/route_map.dart';
import '../../widgets/pickers.dart';
import '../../l10n/l10n.dart';

final _proposalDetailProvider = FutureProvider.autoDispose
    .family<TripProposalDetail, String>(
      (ref, tripId) =>
          ref.watch(freightProvider.notifier).getProposalDetail(tripId),
    );

/// Displays server-generated QISA trip proposals with route sequences, cost
/// allocations and reasons for shipments the optimizer could not assign.
///
/// Proposals are never confirmed here: acceptance happens explicitly from
/// the trip proposal card and only for the owning transporter.
class OptimiserScreen extends ConsumerStatefulWidget {
  const OptimiserScreen({super.key, this.lastRun});

  final OptimizationRunResult? lastRun;

  @override
  ConsumerState<OptimiserScreen> createState() => _OptimiserScreenState();
}

class _OptimiserScreenState extends ConsumerState<OptimiserScreen> {
  String? _decidingTrip;
  bool _accepting = false;

  Future<void> _accept(String tripId) async {
    if (_decidingTrip != null) return;
    setState(() {
      _decidingTrip = tripId;
      _accepting = true;
    });
    try {
      await ref.read(freightProvider.notifier).acceptProposal(tripId);
      if (mounted) {
        showAppSnackBar(
          context,
          'Trip accepted — shipments are now booked on this route.',
          icon: Icons.check_circle_outline_rounded,
        );
        context.go('/porter/trips');
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(
          context,
          'Acceptance failed: $error',
          icon: Icons.info_outline_rounded,
        );
      }
    } finally {
      if (mounted) setState(() => _decidingTrip = null);
    }
  }

  Future<void> _reject(String tripId) async {
    if (_decidingTrip != null) return;
    setState(() {
      _decidingTrip = tripId;
      _accepting = false;
    });
    try {
      await ref
          .read(freightProvider.notifier)
          .rejectProposal(
            tripId,
            reason: 'Rejected from route planning screen',
          );
      if (mounted) {
        showAppSnackBar(
          context,
          'Proposal rejected — shipments released for re-optimization.',
          icon: Icons.undo_rounded,
        );
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(
          context,
          'Rejection failed: $error',
          icon: Icons.info_outline_rounded,
        );
      }
    } finally {
      if (mounted) setState(() => _decidingTrip = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(porterTripSyncProvider);
    final l10n = context.l10n;
    final AsyncValue<FreightState> freight = ref.watch(freightProvider);
    final TextTheme text = Theme.of(context).textTheme;
    final FreightState? state = freight.valueOrNull;
    final List<TripModel> proposals = (state?.trips ?? const <TripModel>[])
        .where((TripModel trip) => trip.status == 'proposed')
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.opt_title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: <Widget>[
            Text(l10n.js_saveNote, style: text.bodySmall),
            const SizedBox(height: 16),
            if (widget.lastRun != null) ...<Widget>[
              const SizedBox(height: 16),
              _RunSummaryCard(result: widget.lastRun!),
            ],
            const SizedBox(height: 16),
            if (freight.isLoading && state == null)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (proposals.isEmpty) ...<Widget>[
              _Banner(
                icon: Icons.inbox_outlined,
                text: widget.lastRun == null
                    ? 'No open proposals yet. Save your route to request '
                          'optimized trip suggestions.'
                    : 'No trip proposals were created for the current '
                          'shipments and vehicles.',
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => context.push('/porter/journey-setup'),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.porterHome_planAJourney),
              ),
            ] else
              for (final TripModel trip in proposals)
                _ProposalCard(
                  trip: trip,
                  detail: ref
                      .watch(_proposalDetailProvider(trip.id))
                      .valueOrNull,
                  onAccept: _decidingTrip == null
                      ? () => _accept(trip.id)
                      : null,
                  onReject: _decidingTrip == null
                      ? () => _reject(trip.id)
                      : null,
                  accepting: _decidingTrip == trip.id && _accepting,
                  rejecting: _decidingTrip == trip.id && !_accepting,
                ),
            if (widget.lastRun != null &&
                widget.lastRun!.unassignedReasons.isNotEmpty) ...<Widget>[
              const SizedBox(height: 8),
              Text('Unassigned shipments', style: text.titleMedium),
              const SizedBox(height: 4),
              for (final MapEntry<String, String> entry
                  in widget.lastRun!.unassignedReasons.entries)
                _Banner(
                  icon: Icons.inventory_2_outlined,
                  text: '${_shipmentLabel(state, entry.key)}: ${entry.value}',
                ),
            ],
          ],
        ),
      ),
    );
  }
}

String _shipmentLabel(FreightState? state, String shipmentId) {
  final ShipmentModel? shipment = state?.shipments
      .where((ShipmentModel candidate) => candidate.id == shipmentId)
      .firstOrNull;
  return shipment?.pickupLocation ?? 'Shipment ${shipmentId.substring(0, 8)}';
}

class _RunSummaryCard extends StatelessWidget {
  const _RunSummaryCard({required this.result});

  final OptimizationRunResult result;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Icon(Icons.task_alt_rounded, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Run ${result.status} • ${result.algorithmName}'
                    '${result.algorithmVersion == null ? '' : ' (${result.algorithmVersion})'}',
                    style: text.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${result.tripsCreated} trip(s) proposed • '
              '${result.shipmentsAssigned} shipment(s) assigned • '
              '${result.shipmentsUnassigned} unassigned'
              '${result.executionTimeMs == null ? '' : ' • ${result.executionTimeMs} ms'}',
              style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProposalCard extends StatelessWidget {
  const _ProposalCard({
    required this.trip,
    required this.detail,
    required this.onAccept,
    required this.onReject,
    required this.accepting,
    required this.rejecting,
  });

  final TripModel trip;
  final TripProposalDetail? detail;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final bool accepting;
  final bool rejecting;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final List<ProposalStop> stops = detail?.stops ?? const <ProposalStop>[];
    final Map<String, ProposalShipment> shipmentsById =
        <String, ProposalShipment>{
          for (final ProposalShipment shipment
              in detail?.shipments ?? const <ProposalShipment>[])
            shipment.shipmentId: shipment,
        };
    final List<AppLocation> routePoints = <AppLocation>[];
    final List<RouteMarker> routeMarkers = <RouteMarker>[];
    final AppLocation? routeOrigin = detail?.routeOrigin;
    final AppLocation? routeDestination = detail?.routeDestination;
    if (routeOrigin != null) {
      routePoints.add(routeOrigin);
      routeMarkers.add(
        RouteMarker(
          location: routeOrigin,
          kind: RouteMarkerKind.start,
          label: routeOrigin.name,
        ),
      );
    }
    for (final ProposalStop stop in stops) {
      final AppLocation location = AppLocation.fromCoordinates(
        name: stop.locationName,
        lat: stop.latitude,
        lng: stop.longitude,
      );
      if (routePoints.isEmpty ||
          routePoints.last.latitude != location.latitude ||
          routePoints.last.longitude != location.longitude) {
        routePoints.add(location);
      }
      routeMarkers.add(
        RouteMarker(
          location: location,
          kind: stop.stopType == 'pickup'
              ? RouteMarkerKind.pickup
              : RouteMarkerKind.delivery,
          label: stop.locationName,
        ),
      );
    }
    if (routeDestination != null) {
      if (routePoints.isEmpty ||
          routePoints.last.latitude != routeDestination.latitude ||
          routePoints.last.longitude != routeDestination.longitude) {
        routePoints.add(routeDestination);
      }
      routeMarkers.add(
        RouteMarker(
          location: routeDestination,
          kind: RouteMarkerKind.end,
          label: routeDestination.name,
        ),
      );
    }
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Icon(Icons.local_shipping_rounded, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Trip proposal • ${trip.totalCargoKg?.round() ?? '?'} kg total',
                    style: text.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Optimizer estimate: ${trip.distanceKm?.round() ?? '?'} km • '
              'planned ${_durationLabel(trip.estimatedDurationHours)} • '
              'est. cost ${formatRupees(trip.estimatedTotalCost ?? 0)}'
              '${_utilizationLabel()}',
              style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            if (routePoints.length >= 2) ...<Widget>[
              const SizedBox(height: 10),
              RouteMap(
                showBadge: false,
                route: routePoints,
                markers: routeMarkers,
                height: 180,
              ),
              const SizedBox(height: 2),
              Text(
                'Stop order follows the optimizer. Distance and duration '
                'above are the optimizer estimates; the map is illustrative, '
                'not turn-by-turn navigation.',
                style: text.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            if (stops.isNotEmpty) ...<Widget>[
              const SizedBox(height: 10),
              Text('Pickup & delivery sequence', style: text.labelLarge),
              const SizedBox(height: 4),
              for (final ProposalStop stop in stops)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          SizedBox(
                            width: 26,
                            child: Text(
                              '${stop.stopSequence}.',
                              style: text.bodySmall,
                            ),
                          ),
                          Icon(
                            stop.stopType == 'pickup'
                                ? Icons.outbound_rounded
                                : Icons.move_down_rounded,
                            size: 14,
                            color: stop.stopType == 'pickup'
                                ? Colors.green
                                : Colors.deepOrange,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '${stop.stopType == 'pickup' ? 'Pickup' : 'Delivery'} • '
                              '${stop.locationName}',
                              style: text.bodySmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (shipmentsById[stop.shipmentId] case final shipment?)
                        Padding(
                          padding: const EdgeInsets.only(left: 48, top: 2),
                          child: Text(
                            '${stop.stopType == 'pickup' ? 'Load' : 'Deliver'}: '
                            '${shipment.goodsType} • '
                            '${_formatQuantityKg(shipment.quantityKg)} kg',
                            style: text.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
            if (detail != null && detail!.shipments.isNotEmpty) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                'Loads on this trip (${detail!.shipments.length})',
                style: text.labelLarge,
              ),
              const SizedBox(height: 4),
              for (final ProposalShipment shipment in detail!.shipments)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '${shipment.goodsType} • '
                        '${_formatQuantityKg(shipment.quantityKg)} kg',
                        style: text.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${shipment.pickupLocation} → ${shipment.destination}',
                        style: text.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
            ],
            if (detail != null && detail!.allocations.isNotEmpty) ...<Widget>[
              const SizedBox(height: 10),
              Text('Cost allocation per shipment', style: text.labelLarge),
              const SizedBox(height: 4),
              for (final ProposalAllocation allocation in detail!.allocations)
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          _shipmentLabelShort(allocation.shipmentId),
                          style: text.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        formatRupees(allocation.estimatedAmount ?? 0),
                        style: text.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onReject,
                    icon: const Icon(Icons.close_rounded, size: 18),
                    label: Text(rejecting ? 'Rejecting…' : 'Reject'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onAccept,
                    icon: accepting
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_rounded, size: 18),
                    label: Text(accepting ? 'Accepting…' : 'Accept'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Vehicle utilization for this proposal: total cargo vs vehicle capacity
  /// (capacity comes from the embedded vehicle row when present).
  String _utilizationLabel() {
    final Map<String, dynamic>? vehicle = trip.vehicle;
    final double? capacityKg = vehicle == null
        ? null
        : (vehicle['capacity_kg'] as num?)?.toDouble();
    final double? cargoKg = trip.totalCargoKg;
    if (capacityKg == null ||
        cargoKg == null ||
        capacityKg <= 0 ||
        cargoKg < 0) {
      return '';
    }
    final int percent = (cargoKg / capacityKg * 100).round();
    return ' • ${cargoKg.round()}/$capacityKg kg ($percent% utilized)';
  }

  String _durationLabel(double? hours) {
    if (hours == null) return 'duration ?';
    final int minutes = (hours * 60).round();
    if (minutes < 60) return '$minutes min';
    return '${(minutes / 60).toStringAsFixed(1)} h';
  }

  String _shipmentLabelShort(String shipmentId) =>
      'Shipment ${shipmentId.length > 8 ? shipmentId.substring(0, 8) : shipmentId}';

  String _formatQuantityKg(double quantityKg) =>
      quantityKg == quantityKg.roundToDouble()
      ? quantityKg.toStringAsFixed(0)
      : quantityKg.toStringAsFixed(1);
}

class _Banner extends StatelessWidget {
  const _Banner({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: <Widget>[
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }
}
