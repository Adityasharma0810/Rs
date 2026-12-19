import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api/error_mapper.dart';
import '../core/constants/app_colors.dart';
import '../l10n/l10n.dart';
import '../models/freight_state.dart';
import '../providers/freight_provider.dart';
import 'common.dart';
import 'pickers.dart';

/// Reproducible across the two demo devices. Never use as proof of identity.
/// One transition covers every order on the trip, including pooled loads.
String demoTripCode(String tripId, {required bool delivery}) {
  final seed = tripId.codeUnits.fold<int>(
    0,
    (sum, unit) => (sum * 31 + unit) % 4500,
  );
  return ((delivery ? 5500 : 1000) + seed).toString();
}

class _CodeLabel extends StatelessWidget {
  const _CodeLabel(this.id, this.delivery);
  final String id;
  final bool delivery;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(delivery ? l.deliveryCode : l.pickupCode),
        Text(
          demoTripCode(id, delivery: delivery),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.primary,
            letterSpacing: 6,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(l.demoCode, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class ShipmentCode extends ConsumerWidget {
  const ShipmentCode(this.shipment, {super.key});
  final ShipmentModel shipment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final delivery = shipment.statusEnum == ShipmentStatus.in_transit;
    if (!delivery && shipment.statusEnum != ShipmentStatus.booked) {
      return const SizedBox.shrink();
    }
    final trip = ref
        .watch(freightProvider)
        .valueOrNull
        ?.trips
        .where(
          (t) =>
              t.status == (delivery ? 'in_transit' : 'accepted') &&
              t.orders.any((o) => o['shipment_id'] == shipment.id),
        )
        .firstOrNull;
    if (trip == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        color: AppColors.softGreen,
        child: _CodeLabel(trip.id, delivery),
      ),
    );
  }
}

Future<bool> confirmDemoCode(
  BuildContext context,
  String tripId, {
  required bool delivery,
}) async {
  final l = context.l10n;
  final code = demoTripCode(tripId, delivery: delivery);
  final form = GlobalKey<FormState>();
  return await showDialog<bool>(
        context: context,
        builder: (dialog) {
          void verify() {
            if (form.currentState!.validate()) Navigator.pop(dialog, true);
          }

          return AlertDialog(
            scrollable: true,
            title: Text(delivery ? l.handoffFinish : l.handoffStart),
            content: Form(
              key: form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _CodeLabel(tripId, delivery),
                  const SizedBox(height: 14),
                  TextFormField(
                    key: const ValueKey('trip-code'),
                    autofocus: true,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    decoration: InputDecoration(
                      hintText: '••••',
                      errorMaxLines: 3,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) => value == code ? null : l.codeInvalid,
                    onFieldSubmitted: (_) => verify(),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l.tripAllLoads,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                onPressed: verify,
                child: Text(delivery ? l.handoffFinish : l.handoffStart),
              ),
            ],
          );
        },
      ) ??
      false;
}

class TripProgressButton extends ConsumerStatefulWidget {
  const TripProgressButton(this.trip, {super.key});
  final TripModel trip;

  @override
  ConsumerState<TripProgressButton> createState() => _TripProgressButtonState();
}

class _TripProgressButtonState extends ConsumerState<TripProgressButton> {
  bool _busy = false;

  Future<void> _advance() async {
    final trip = widget.trip;
    final delivery = trip.status == 'in_transit';
    setState(() => _busy = true);
    try {
      if (!await confirmDemoCode(context, trip.id, delivery: delivery) ||
          !mounted) {
        return;
      }
      if (ref.read(freightProvider).valueOrNull?.tripById(trip.id)?.status !=
          trip.status) {
        return;
      }
      final notifier = ref.read(freightProvider.notifier);
      if (delivery) {
        await notifier.completeTrip(trip.id);
      } else {
        await notifier.startTrip(trip.id);
      }
      if (mounted) {
        showAppSnackBar(
          context,
          delivery
              ? context.l10n.trips_statusCompleted
              : context.l10n.trips_statusInProgress,
        );
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, friendlyErrorMessage(context.l10n, error));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final delivery = widget.trip.status == 'in_transit';
    if (!delivery && widget.trip.status != 'accepted') {
      return const SizedBox.shrink();
    }
    return FilledButton.icon(
      onPressed: _busy ? null : _advance,
      icon: const Icon(Icons.pin_outlined),
      label: Text(delivery ? l.handoffFinish : l.handoffStart),
    );
  }
}
