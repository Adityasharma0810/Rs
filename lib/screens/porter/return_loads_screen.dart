import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/mock_geo.dart';
import '../../core/utils/locations.dart';
import '../../core/api/error_mapper.dart';
import '../../l10n/l10n.dart';
import '../../models/app_location.dart';
import '../../models/freight_state.dart';
import '../../models/return_load_model.dart';
import '../../providers/freight_provider.dart';
import '../../providers/porter_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/pickers.dart';
import '../../widgets/route_map.dart';


class _FindReturnCargoButton extends ConsumerStatefulWidget {
  const _FindReturnCargoButton({required this.corridor});

  final String corridor;

  @override
  ConsumerState<_FindReturnCargoButton> createState() => _FindReturnCargoButtonState();
}

/// Fetches live return-load proposals from the backend and updates
/// [returnLoadsProvider]. Returns the mapped list.
Future<List<ReturnLoad>> fetchReturnLoads(WidgetRef ref) async {
  final proposals = await ref.read(freightProvider.notifier).loadReturnLoads();
  final shipments = ref.read(freightProvider).valueOrNull?.shipments ??
      const <ShipmentModel>[];
  final byId = <String, ShipmentModel>{
    for (final shipment in shipments) shipment.id: shipment,
  };
  final mapped = proposals
      .map((proposal) => returnLoadFromApi(proposal, byId[proposal.shipmentId]))
      .toList();
  ref.read(returnLoadsProvider.notifier).state = mapped;
  return mapped;
}

class _FindReturnCargoButtonState extends ConsumerState<_FindReturnCargoButton> {
  bool _searching = false;

  Future<void> _search() async {
    setState(() => _searching = true);
    try {
      final List<ReturnLoad> found = await fetchReturnLoads(ref);
      if (!mounted) return;
      showAppSnackBar(
        context,
        found.isEmpty
            ? context.l10n.porterHome_noReturnLoadsFound
            : '${found.length} return-load proposal(s) found — proposals only, nothing assigned.',
        icon: Icons.radar_rounded,
      );
    } catch (error) {
      if (mounted) {
        showAppSnackBar(
          context,
          'Return-load scan failed: $error',
          icon: Icons.info_outline_rounded,
        );
      }
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: _searching ? null : _search,
        style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
        icon: _searching
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.radar_rounded, size: 19),
        label: Text(
          _searching
              ? l10n.porterHome_scanningReverseCorridor
              : l10n.porterHome_findReturnCargo,
        ),
      ),
    );
  }
}

class ReturnLoadsScreen extends ConsumerWidget {
  const ReturnLoadsScreen({super.key});

  Future<void> _attach(BuildContext context, WidgetRef ref, ReturnLoad load) async {
    final String? tripId = load.tripId;
    if (tripId == null) {
      showAppSnackBar(
        context,
        'This return load has no live trip attached.',
        icon: Icons.info_outline_rounded,
      );
      return;
    }
    final String? shipmentId = _shipmentIdFromProposal(load.id);
    if (shipmentId == null) {
      showAppSnackBar(
        context,
        'This proposal is missing its shipment reference.',
        icon: Icons.info_outline_rounded,
      );
      return;
    }
    try {
      await ref.read(freightProvider.notifier).acceptReturnLoad(tripId, shipmentId);
    } catch (error) {
      if (context.mounted) {
        showAppSnackBar(
          context,
          friendlyErrorMessage(context.l10n, error),
          icon: Icons.info_outline_rounded,
        );
      }
      return;
    }
    // Track the accepted proposal for the accepted list.
    final List<ReturnLoad> accepted =
        List<ReturnLoad>.from(ref.read(acceptedReturnLoadsProvider));
    accepted.add(load);
    ref.read(acceptedReturnLoadsProvider.notifier).state = accepted;
    final List<ReturnLoad> remaining = ref.read(returnLoadsProvider);
    ref.read(returnLoadsProvider.notifier).state = remaining
        .where((ReturnLoad candidate) => candidate.id != load.id)
        .toList();
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      '${load.cargoName} attached to the trip proposal (still requires acceptance flow).',
      icon: Icons.replay_circle_filled_rounded,
    );
  }

  /// Proposal ids look like `return-load:{vehicle_id}:{shipment_id}`.
  String? _shipmentIdFromProposal(String proposalId) {
    final List<String> parts = proposalId.split(':');
    return parts.length >= 3 ? parts.sublist(2).join(':') : null;
  }

  void _whyNot(BuildContext context, ReturnLoad load) {
    showInfoDialog(
      context,
      title: 'Capacity check',
      message:
          '${load.cargoName} needs ${formatWeight(load.weightKg)} and ${formatVolume(load.volumeM3)}. ${load.compatibility}. Attach a smaller return load or change the vehicle in Journey Setup.',
      icon: Icons.inventory_2_outlined,
      buttonLabel: 'Understood',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final List<ReturnLoad> all = ref.watch(returnLoadsProvider);
    final List<ReturnLoad> accepted = ref.watch(acceptedReturnLoadsProvider);
    final Set<String> acceptedIds = accepted.map((load) => load.id).toSet();
    final int openCount = all
        .where((load) => !acceptedIds.contains(load.id))
        .length;
    final TripModel? trip = ref.watch(activeTripProvider);
    final double projected = ref.watch(projectedTourEarningsProvider);
    final TextTheme text = Theme.of(context).textTheme;
    final List<AppLocation> route = MockGeo.uniqueLocations(<AppLocation>[
      Locations.hoskote,
      Locations.tumakuru,
    ]);
    final double baseEarnings = trip?.estimatedTotalCost ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Return loads'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Earnings',
            onPressed: () => context.push('/porter/earnings'),
            icon: const Icon(Icons.show_chart_rounded, size: 20),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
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
                        'Fill the home leg',
                        style: text.headlineSmall?.copyWith(fontSize: 21),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${route.first.town} → ${route.last.town} • reverse corridor scan',
                        style: text.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SoftChip(
                  label: 'Autopilot',
                  dense: true,
                  icon: Icons.replay_circle_filled_rounded,
                  foreground: AppColors.secondary,
                  background: AppColors.softBlue,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (trip == null)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InfoBanner(
                  title: 'No active trip',
                  message: 'You can reserve return cargo now. Projected earnings use the return loads alone until a trip is created.',
                  tone: BannerTone.warning,
                  icon: Icons.info_outline_rounded,
                  actionLabel: 'Plan a journey',
                  onAction: () => context.push('/porter/journey-setup'),
                ),
              ),
            AppCard(
              padding: const EdgeInsets.all(10),
              elevated: false,
              child: RouteMap(
                route: route,
                markers: <RouteMarker>[
                  RouteMarker(
                    location: route.first,
                    kind: RouteMarkerKind.start,
                    code: 'Drop',
                    label: route.first.town,
                  ),
                  RouteMarker(
                    location: route.last,
                    kind: RouteMarkerKind.end,
                    code: 'Home',
                    label: route.last.town,
                  ),
                ],
                height: 175,
                progress: 0.5,
              ),
            ),
            const SizedBox(height: 12),
            _FindReturnCargoButton(corridor: '${route.last.town} → ${route.first.town}'),
            const SizedBox(height: 12),
            AppCard(
              padding: const EdgeInsets.all(17),
              color: AppColors.primary,
              borderColor: AppColors.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Projected tour earnings',
                          style: text.labelMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.78),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SoftChip(
                        label: '${accepted.length} attached',
                        dense: true,
                        foreground: Colors.white,
                        background: Colors.white.withValues(alpha: 0.16),
                        icon: Icons.inventory_2_outlined,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatRupees(projected),
                    style: text.displaySmall?.copyWith(
                      color: Colors.white,
                      fontSize: 30,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${formatRupees(baseEarnings)} trip + ${formatRupees(projected - baseEarnings)} return cargo • illustrative',
                    style: text.labelSmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.72),
                      fontSize: 10.5,
                    ),
                  ),
                ],
              ),
            ),
            if (accepted.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              AppCard(
                padding: const EdgeInsets.all(14),
                elevated: false,
                color: AppColors.softGreen.withValues(alpha: 0.55),
                borderColor: const Color(0xFFD6E8DD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          'Attached return cargo',
                          style: text.titleSmall?.copyWith(fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    for (final ReturnLoad load in accepted)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                '${load.cargoName} • ${load.routeLabel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: text.bodySmall?.copyWith(
                                  fontSize: 11,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                            Text(
                              formatRupees(load.earnings),
                              style: text.labelSmall?.copyWith(
                                color: AppColors.success,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            SectionHeader(
              title: l10n.porterHome_returnOpportunities,
              subtitle: l10n.porterHome_returnOpportunitiesSubtitle(openCount),
            ),
            const SizedBox(height: 9),
            for (final ReturnLoad load in all) ...<Widget>[
              _ReturnLoadCard(
                load: load,
                accepted: acceptedIds.contains(load.id),
                onAttach: () => _attach(context, ref, load),
                onWhyNot: () => _whyNot(context, load),
              ),
              const SizedBox(height: 9),
            ],
            if (openCount == 0)
              EmptyState(
                icon: accepted.isEmpty
                    ? Icons.inventory_2_outlined
                    : Icons.check_circle_outline_rounded,
                title: accepted.isEmpty
                    ? l10n.porterHome_noReturnLoadsFound
                    : l10n.porterHome_homeLegFull,
                message: accepted.isEmpty
                    ? l10n.porterHome_noAvailableLoadsMessage
                    : l10n.porterHome_homeLegFullMessage,
                compact: true,
              ),
            const SizedBox(height: 6),
            FilledButton.icon(
              onPressed: () => context.push(
                trip == null
                    ? '/porter/journey-setup'
                    : '/porter/route-control/${trip.id}',
              ),
              icon: Icon(
                trip == null
                    ? Icons.edit_road_rounded
                    : Icons.alt_route_rounded,
                size: 19,
              ),
              label: Text(
                trip == null ? 'Plan a journey' : 'Review route control',
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => context.push('/porter/earnings'),
              icon: const Icon(Icons.show_chart_rounded, size: 18),
              label: const Text('View earnings'),
            ),
            const SizedBox(height: 12),
            InfoBanner(
              message: 'Return-load matches are mock suggestions. Attaching cargo updates the shared trip earnings projection but does not create a real booking.',
              tone: BannerTone.neutral,
              icon: Icons.info_outline_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReturnLoadCard extends StatelessWidget {
  const _ReturnLoadCard({
    required this.load,
    required this.accepted,
    required this.onAttach,
    required this.onWhyNot,
  });

  final ReturnLoad load;
  final bool accepted;
  final VoidCallback onAttach;
  final VoidCallback onWhyNot;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(14),
      elevated: false,
      color: accepted ? AppColors.softGreen.withValues(alpha: 0.45) : null,
      borderColor: accepted ? const Color(0xFFD6E8DD) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              IconBubble(
                icon: load.fitsCapacity
                    ? Icons.replay_rounded
                    : Icons.warning_amber_rounded,
                color: load.fitsCapacity
                    ? AppColors.success
                    : const Color(0xFFA66B10),
                background: load.fitsCapacity
                    ? AppColors.successLight
                    : AppColors.warningLight,
                size: 38,
                iconSize: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            load.cargoName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.titleSmall?.copyWith(fontSize: 13.5),
                          ),
                        ),
                        if (load.badge != null)
                          SoftChip(
                            label: load.badge!,
                            dense: true,
                            foreground: AppColors.secondary,
                            background: AppColors.softBlue,
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${load.supplier} • ${load.supplierType}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              const Icon(
                Icons.trip_origin_rounded,
                size: 12,
                color: AppColors.success,
              ),
              const SizedBox(width: 4),
              Text(
                load.pickup.town,
                style: text.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: Icon(
                  Icons.arrow_right_alt_rounded,
                  size: 16,
                  color: AppColors.textMuted,
                ),
              ),
              const Icon(
                Icons.location_on_rounded,
                size: 12,
                color: AppColors.primary,
              ),
              const SizedBox(width: 4),
              Text(
                load.drop.town,
                style: text.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                formatRupees(load.earnings),
                style: text.titleSmall?.copyWith(
                  color: AppColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: <Widget>[
              SoftChip(
                label: formatWeight(load.weightKg),
                icon: Icons.scale_outlined,
                dense: true,
                foreground: AppColors.textSecondary,
                background: AppColors.softGrey,
              ),
              SoftChip(
                label: formatVolume(load.volumeM3),
                icon: Icons.view_in_ar_outlined,
                dense: true,
                foreground: AppColors.textSecondary,
                background: AppColors.softGrey,
              ),
              SoftChip(
                label: '+${load.extraKm.round()} km • +${load.extraMin} min',
                icon: Icons.alt_route_rounded,
                dense: true,
                foreground: AppColors.textSecondary,
                background: AppColors.softGrey,
              ),
              SoftChip(
                label: load.compatibility,
                icon: load.fitsCapacity
                    ? Icons.check_circle_outline_rounded
                    : Icons.info_outline_rounded,
                dense: true,
                foreground: load.fitsCapacity
                    ? AppColors.success
                    : const Color(0xFFA66B10),
                background: load.fitsCapacity
                    ? AppColors.successLight
                    : AppColors.warningLight,
              ),
            ],
          ),
          if (load.note.isNotEmpty) ...<Widget>[
            const SizedBox(height: 7),
            Text(
              load.note,
              style: text.labelSmall?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 10.5,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 10),
          if (accepted)
            Row(
              children: <Widget>[
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 17,
                ),
                const SizedBox(width: 6),
                Text(
                  'Attached to this tour',
                  style: text.labelSmall?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child: load.fitsCapacity
                  ? FilledButton.icon(
                      onPressed: onAttach,
                      icon: const Icon(Icons.add_rounded, size: 17),
                      label: const Text('Attach return load'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(48, 48),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: onWhyNot,
                      icon: const Icon(Icons.help_outline_rounded, size: 17),
                      label: const Text('Why it does not fit'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(48, 48),
                      ),
                    ),
            ),
        ],
      ),
    );
  }
}
