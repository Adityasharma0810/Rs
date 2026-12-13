import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/utils/formatters.dart';
import '../../l10n/l10n.dart';
import '../../models/trip_model.dart';
import '../../providers/porter_provider.dart';
import '../../widgets/charts.dart';
import '../../widgets/common.dart';
import '../../widgets/pickers.dart';

enum _EarningsPeriod { week, month }

class PorterEarningsScreen extends ConsumerStatefulWidget {
  const PorterEarningsScreen({super.key});

  @override
  ConsumerState<PorterEarningsScreen> createState() =>
      _PorterEarningsScreenState();
}

class _PorterEarningsScreenState extends ConsumerState<PorterEarningsScreen> {
  _EarningsPeriod _period = _EarningsPeriod.week;
  bool _downloading = false;

  static const List<ChartDatum> _weekBars = <ChartDatum>[
    ChartDatum(label: 'Mon', value: 2400),
    ChartDatum(label: 'Tue', value: 3850),
    ChartDatum(label: 'Wed', value: 2100),
    ChartDatum(label: 'Thu', value: 4600),
    ChartDatum(label: 'Fri', value: 3200),
    ChartDatum(label: 'Sat', value: 5100),
    ChartDatum(label: 'Sun', value: 3850),
  ];

  static const List<ChartDatum> _monthBars = <ChartDatum>[
    ChartDatum(label: 'W1', value: 18400),
    ChartDatum(label: 'W2', value: 22100),
    ChartDatum(label: 'W3', value: 17600),
    ChartDatum(label: 'W4', value: 24300),
  ];

  static const List<ChartDatum> _weekLine = <ChartDatum>[
    ChartDatum(label: 'Mon', value: 2400),
    ChartDatum(label: 'Tue', value: 3850),
    ChartDatum(label: 'Wed', value: 2100),
    ChartDatum(label: 'Thu', value: 4600),
    ChartDatum(label: 'Fri', value: 3200),
    ChartDatum(label: 'Sat', value: 5100),
    ChartDatum(label: 'Sun', value: 3850),
  ];

  static const List<ChartDatum> _monthLine = <ChartDatum>[
    ChartDatum(label: 'W1', value: 18400),
    ChartDatum(label: 'W2', value: 22100),
    ChartDatum(label: 'W3', value: 17600),
    ChartDatum(label: 'W4', value: 24300),
  ];

  Future<void> _download() async {
    final l10n = context.l10n;
    setState(() => _downloading = true);
    await simulateDelay(duration: const Duration(milliseconds: 750));
    if (!mounted) return;
    setState(() => _downloading = false);
    showAppSnackBar(
      context,
      l10n.porterTrips_demoStatementMessage,
      icon: Icons.description_outlined,
    );
  }

  void _payoutSettings() {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (BuildContext sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.porterTrips_payoutSettings,
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.porterTrips_payoutSettingsDemoNote,
                style: Theme.of(sheetContext).textTheme.bodySmall
                    ?.copyWith(color: AppColors.textSecondary, height: 1.45),
              ),
              const SizedBox(height: 14),
              AppCard(
                padding: const EdgeInsets.all(13),
                elevated: false,
                child: ActionTile(
                  icon: Icons.account_balance_outlined,
                  title: l10n.porterTrips_bankAccountDemo,
                  subtitle: l10n.porterTrips_weeklySettlementIllustrative,
                  trailing: const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.success,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              AppCard(
                padding: const EdgeInsets.all(13),
                elevated: false,
                child: ActionTile(
                  icon: Icons.qr_code_2_rounded,
                  title: l10n.porterTrips_upiDemo,
                  subtitle: l10n.porterTrips_instantPayoutFuture,
                  trailing: const Icon(
                    Icons.radio_button_unchecked_rounded,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  showAppSnackBar(
                    context,
                    l10n.porterTrips_payoutSettingsReadOnly,
                    icon: Icons.lock_outline_rounded,
                  );
                },
                child: Text(l10n.close),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final List<Trip> completed = ref.watch(porterCompletedTripsProvider);
    final TextTheme text = Theme.of(context).textTheme;
    final bool week = _period == _EarningsPeriod.week;
    final double total = week ? 25100 : 82400;
    final int tripCount = week ? 6 : 21;
    final double average = total / tripCount;
    final double returnEarnings = week ? 2100 : 6840;
    final List<ChartDatum> bars = week ? _weekBars : _monthBars;
    final List<ChartDatum> line = week ? _weekLine : _monthLine;
    final String periodLabel = week ? l10n.porterTrips_week : l10n.porterTrips_month;
    final List<DonutSegment> segments = <DonutSegment>[
      DonutSegment(
        label: l10n.porterTrips_tripPayouts,
        value: total * 0.62,
        color: AppColors.primary,
      ),
      DonutSegment(
        label: l10n.porterTrips_returnLoadsSegment,
        value: returnEarnings,
        color: AppColors.secondary,
      ),
      DonutSegment(
        label: l10n.porterTrips_bonuses,
        value: total * 0.15,
        color: AppColors.warning,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.porterTrips_earningsTitle),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.porterTrips_payoutSettings,
            onPressed: _payoutSettings,
            icon: const Icon(Icons.account_balance_outlined),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            await simulateDelay(duration: const Duration(milliseconds: 550));
            if (!context.mounted) return;
            setState(() {});
            showAppSnackBar(context, l10n.porterTrips_earningsRefreshed);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: AppSpacing.screen,
            children: <Widget>[
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: <Widget>[
                  for (final _EarningsPeriod period in _EarningsPeriod.values)
                    ChoiceChip(
                      label: Text(
                        period == _EarningsPeriod.week
                            ? l10n.porterTrips_periodThisWeek
                            : l10n.porterTrips_periodThisMonth,
                      ),
                      selected: _period == period,
                      onSelected: (_) => setState(() => _period = period),
                    ),
                ],
              ),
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
                            week
                                ? l10n.porterTrips_thisWeekEarnings
                                : l10n.porterTrips_thisMonthEarnings,
                            style: text.labelMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.78),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SoftChip(
                          label: l10n.porterTrips_tripsCount(tripCount),
                          dense: true,
                          foreground: Colors.white,
                          background: Colors.white.withValues(alpha: 0.16),
                          icon: Icons.local_shipping_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      formatRupees(total),
                      style: text.displaySmall?.copyWith(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.porterTrips_grossPayoutSummary(formatRupees(average)),
                      style: text.labelSmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 10.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.trending_up_rounded,
                          size: 17,
                          color: AppColors.logoMint,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            l10n.porterTrips_vsPreviousPeriod(periodLabel),
                            style: text.labelSmall?.copyWith(
                              color: AppColors.logoMint,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.porterTrips_demoCurrency,
                          style: text.labelSmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.55),
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: StatTile(
                      label: l10n.porterTrips_today,
                      value: formatCompactRupees(3850),
                      icon: Icons.today_outlined,
                      helper: l10n.porterTrips_illustrativePayout,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatTile(
                      label: l10n.porterTrips_totalTrips,
                      value: '${ref.watch(porterMetricsProvider).completedTrips}',
                      icon: Icons.check_circle_outline_rounded,
                      accent: AppColors.success,
                      background: AppColors.successLight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: StatTile(
                      label: l10n.porterTrips_avgPerTrip,
                      value: formatCompactRupees(average),
                      icon: Icons.show_chart_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatTile(
                      label: l10n.porterTrips_returnLoads,
                      value: formatCompactRupees(returnEarnings),
                      icon: Icons.replay_rounded,
                      accent: AppColors.secondary,
                      background: AppColors.softBlue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatTile(
                      label: l10n.porterTrips_bonus,
                      value: formatCompactRupees(total * 0.15),
                      icon: Icons.workspace_premium_outlined,
                      accent: AppColors.success,
                      background: AppColors.successLight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SectionHeader(
                title: week
                    ? l10n.porterTrips_dailyPayouts
                    : l10n.porterTrips_weeklyPayouts,
                subtitle: l10n.porterTrips_tapBarHint,
              ),
              const SizedBox(height: 8),
              AppCard(
                padding: const EdgeInsets.fromLTRB(10, 12, 10, 6),
                elevated: false,
                child: EarningsBarChart(
                  data: bars,
                  height: 175,
                  highlightIndex: bars.length - 1,
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 6),
                elevated: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              l10n.porterTrips_earningsTrend,
                              style: text.titleSmall?.copyWith(fontSize: 13.5),
                            ),
                          ),
                          ChartLegendDot(
                            color: AppColors.secondary,
                            label: l10n.porterTrips_illustrativePayout,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    EarningsLineChart(data: line, height: 170),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SectionHeader(
                title: l10n.porterTrips_whereItComesFrom,
                subtitle: l10n.porterTrips_demoSplitSubtitle,
              ),
              const SizedBox(height: 9),
              AppCard(
                padding: const EdgeInsets.all(16),
                elevated: false,
                child: Row(
                  children: <Widget>[
                    DonutChart(
                      segments: segments,
                      size: 118,
                      strokeWidth: 15,
                      center: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            formatCompactRupees(total),
                            style: text.titleSmall?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            l10n.porterTrips_totalLabel,
                            style: text.labelSmall?.copyWith(
                              fontSize: 9,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          for (final DonutSegment segment
                              in segments) ...<Widget>[
                            Row(
                              children: <Widget>[
                                ChartLegendDot(
                                  color: segment.color,
                                  label: segment.label,
                                ),
                                const Spacer(),
                                Text(
                                  formatCompactRupees(segment.value),
                                  style: text.labelSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 7),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SectionHeader(
                title: l10n.porterTrips_efficiencyTitle,
                subtitle: l10n.porterTrips_efficiencySubtitle,
              ),
              const SizedBox(height: 9),
              AppCard(
                padding: const EdgeInsets.all(16),
                elevated: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    MetricBar(
                      label: l10n.porterTrips_vehicleCapacityUtilisation,
                      valueLabel:
                          '${(ref.watch(journeyPlanProvider).weightUtilisation * 100).round()}%',
                      fraction: ref
                          .watch(journeyPlanProvider)
                          .weightUtilisation,
                      helper: l10n.porterTrips_bookedOfCapacity(
                        formatWeight(ref.watch(journeyPlanProvider).bookedWeightKg),
                        formatWeight(ref.watch(journeyPlanProvider).capacityKg),
                      ),
                    ),
                    const SizedBox(height: 14),
                    MetricBar(
                      label: l10n.porterTrips_loadedDistance,
                      valueLabel: '68%',
                      fraction: 0.68,
                      color: AppColors.primary,
                      helper: l10n.porterTrips_loadedDistanceHelper,
                    ),
                    const SizedBox(height: 14),
                    MetricBar(
                      label: l10n.porterTrips_emptyDistance,
                      valueLabel: '32%',
                      fraction: 0.32,
                      color: AppColors.warning,
                      helper: l10n.porterTrips_emptyDistanceHelper,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                padding: const EdgeInsets.all(16),
                elevated: false,
                color: AppColors.softGreen.withValues(alpha: 0.5),
                borderColor: const Color(0xFFD6E8DD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            l10n.porterTrips_withVsWithoutTitle,
                            style: text.titleSmall?.copyWith(fontSize: 13.5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _ComparisonBar(
                      label: l10n.porterTrips_outboundOnly,
                      value: week ? 19800 : 65200,
                      maxValue: week ? 25100 : 82400,
                      color: AppColors.textMuted,
                    ),
                    const SizedBox(height: 8),
                    _ComparisonBar(
                      label: l10n.porterTrips_withReturnCargo,
                      value: week ? 25100 : 82400,
                      maxValue: week ? 25100 : 82400,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.trending_up_rounded,
                          size: 17,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            l10n.porterTrips_projectedGain(
                              formatRupees(week ? 5300 : 17200),
                              periodLabel,
                              week ? 148 : 496,
                            ),
                            style: text.labelMedium?.copyWith(
                              color: AppColors.success,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _downloading ? null : _download,
                  icon: _downloading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.download_outlined, size: 18),
                  label: Text(
                    _downloading
                        ? l10n.porterTrips_preparing
                        : l10n.porterTrips_downloadStatementDemo,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: l10n.porterTrips_recentCompletedTrips,
                subtitle: l10n.porterTrips_recentCompletedSubtitle,
                actionLabel: completed.length > 4
                    ? l10n.porterTrips_viewAll
                    : null,
                onAction: completed.length > 4
                    ? () => context.go('/porter/trips')
                    : null,
              ),
              const SizedBox(height: 9),
              if (completed.isEmpty)
                EmptyState(
                  icon: Icons.local_shipping_outlined,
                  title: l10n.porterTrips_noCompletedTrips,
                  message: l10n.porterTrips_noCompletedTripsMessage,
                  compact: true,
                )
              else
                for (final Trip trip in completed.take(4)) ...<Widget>[
                  AppCard(
                    onTap: () => context.push('/porter/trips/${trip.id}'),
                    padding: const EdgeInsets.all(15),
                    elevated: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                '${trip.start.town} → ${trip.end.town}',
                                style: text.titleSmall?.copyWith(fontSize: 13.5),
                              ),
                            ),
                            Text(
                              formatRupees(trip.displayEarnings),
                              style: text.titleMedium?.copyWith(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Wrap(
                          spacing: 5,
                          runSpacing: 5,
                          children: <Widget>[
                            SoftChip(
                              label: formatDateShort(trip.departure),
                              dense: true,
                              icon: Icons.calendar_today_rounded,
                              foreground: AppColors.textSecondary,
                              background: AppColors.softGrey,
                            ),
                            SoftChip(
                              label: '${trip.distanceKm.round()} km',
                              dense: true,
                              foreground: AppColors.textSecondary,
                              background: AppColors.softGrey,
                            ),
                            SoftChip(
                              label: l10n.porterTrips_cargoCountChip(trip.cargoCount),
                              dense: true,
                              foreground: AppColors.textSecondary,
                              background: AppColors.softGrey,
                            ),
                          ],
                        ),
                        const SizedBox(height: 7),
                        Text(
                          l10n.porterTrips_completedOn(formatDateShort(trip.departure)),
                          style: text.labelSmall?.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 9),
                ],
              const SizedBox(height: 8),
              Text(
                l10n.porterTrips_demoDisclaimer,
                textAlign: TextAlign.center,
                style: text.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComparisonBar extends StatelessWidget {
  const _ComparisonBar({
    required this.label,
    required this.value,
    required this.maxValue,
    required this.color,
  });

  final String label;
  final double value;
  final double maxValue;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final double fraction = maxValue <= 0
        ? 0
        : (value / maxValue).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: AppColors.textSecondary),
              ),
            ),
            Text(
              formatRupees(value),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Container(
            height: 10,
            color: AppColors.softGrey,
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: fraction,
              child: Container(color: color),
            ),
          ),
        ),
      ],
    );
  }
}
