import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/utils/phone_actions.dart';
import '../core/utils/formatters.dart';
import '../l10n/l10n.dart';
import '../models/freight_state.dart';
import '../models/trip_model.dart';
import '../providers/auth_provider.dart';
import 'pickers.dart';

/// Empty opens the external contact picker. Never infer the recipient from
/// another load on a shared route or persist a manually entered number.
String? senderNumber(String raw) {
  final value = raw.replaceAll(RegExp(r'[\s()-]'), '');
  if (value.isEmpty) return raw.trim().isEmpty ? '' : null;
  if (RegExp(r'^0?[6-9]\d{9}$').hasMatch(value)) {
    return '91${value.substring(value.length - 10)}';
  }
  if (RegExp(r'^91[6-9]\d{9}$').hasMatch(value)) return value;
  if (RegExp(r'^\+[1-9]\d{7,14}$').hasMatch(value)) return value.substring(1);
  return null;
}

Uri smsDraft(String digits, String message) => Uri.parse(
  'sms:${digits.isEmpty ? '' : '+$digits'}?body=${Uri.encodeComponent(message)}',
);

Future<void> showDriverShare(
  BuildContext context,
  Trip trip,
  AppProfile driver,
) {
  final l = context.l10n;
  final vehicle = [
    trip.vehicleLabel,
    trip.vehicleNumber,
  ].where((s) => s.trim().isNotEmpty).join(' · ');
  final message = [
    'RaahSetu · ${l.tripDetail_tripIdLabel} ${trip.id}',
    '${l.driverNameLabel}: ${driver.fullName}',
    if (hasValidPhone(driver.phone)) '${l.driverContact}: ${driver.phone}',
    if (vehicle.isNotEmpty) '${l.driverVehicle}: $vehicle',
  ].join('\n');
  return _showDraft(context, l.driverShare, message, driverDetails: true);
}

Future<void> showDeliveryReceipt(BuildContext context, ShipmentModel shipment) {
  final l = context.l10n;
  final weight = l.reqDetail_weightKg(exactKg(shipment.quantityKg));
  final message = [
    'RaahSetu · ${l.reqDetail_proofOfDeliveryTitle}',
    l.reqDetail_proofOfDeliveryMessage(shipment.id),
    '${shipment.goodsType} · $weight',
    '${l.reqDetail_pickup}: ${shipment.pickupLocation}',
    '${l.reqDetail_destination}: ${shipment.destination}',
  ].join('\n');
  return _showDraft(context, l.reqDetail_proofOfDeliveryTitle, message);
}

Future<void> _showDraft(
  BuildContext context,
  String title,
  String message, {
  bool driverDetails = false,
}) {
  final l = context.l10n;
  final form = GlobalKey<FormState>();
  String number = '';
  return showDialog<void>(
    context: context,
    builder: (dialog) {
      Future<void> open({required bool sms}) async {
        if (!form.currentState!.validate()) return;
        final phone = senderNumber(number)!;
        if (!sms) {
          return shareOnWhatsApp(dialog, message: message, phone: phone);
        }
        try {
          if (await launchUrl(
            smsDraft(phone, message),
            mode: LaunchMode.externalApplication,
          )) {
            return;
          }
        } on Object {
          // Some devices have no SMS app.
        }
        if (dialog.mounted) {
          await showDialog<void>(
            context: dialog,
            builder: (ctx) => AlertDialog(
              content: Text(l.shareSmsError),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(l.close),
                ),
              ],
            ),
          );
        }
      }

      return AlertDialog(
        scrollable: true,
        title: Text(title),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SelectableText(message),
              if (driverDetails) ...[
                const SizedBox(height: 18),
                TextFormField(
                  keyboardType: TextInputType.phone,
                  onChanged: (s) => number = s,
                  validator: (s) => senderNumber(s ?? '') == null
                      ? l.sharedUi_enterValidPhoneNumber
                      : null,
                  decoration: InputDecoration(
                    labelText: l.senderNumber,
                    hintText: '+91',
                    errorMaxLines: 3,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l.senderHint,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () => open(sms: false),
                icon: const Icon(Icons.chat_outlined),
                label: Text(l.phone_shareWhatsApp),
              ),
              if (driverDetails)
                OutlinedButton.icon(
                  onPressed: () => open(sms: true),
                  icon: const Icon(Icons.sms_outlined),
                  label: const Text('SMS'),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: message));
              if (context.mounted && dialog.mounted) {
                Navigator.pop(dialog);
                showAppSnackBar(context, l.reqDetail_copiedToClipboard(title));
              }
            },
            child: Text(l.copyDetails),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(l.close),
          ),
        ],
      );
    },
  );
}
