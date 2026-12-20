import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api/error_mapper.dart';
import '../l10n/l10n.dart';
import '../models/freight_state.dart';
import '../providers/freight_provider.dart';
import 'pickers.dart';

// Fixed for demos only. This local check does not verify anyone's identity.
const _pickupCode = '2468';
const _deliveryCode = '1357';

Future<bool> confirmDemoCode(
  BuildContext context, {
  required bool delivery,
}) async {
  final l = context.l10n;
  final code = delivery ? _deliveryCode : _pickupCode;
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
                  Text(
                    l.demoCode,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    key: const ValueKey('trip-code'),
                    autofocus: true,
                    obscureText: true,
                    enableSuggestions: false,
                    autocorrect: false,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    decoration: InputDecoration(
                      labelText: delivery ? l.deliveryCode : l.pickupCode,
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
      if (!await confirmDemoCode(context, delivery: delivery) || !mounted) {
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
