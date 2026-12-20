import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../l10n/l10n.dart';

String? demoMobileDigits(String raw) {
  final number = raw.replaceAll(RegExp(r'[\s()-]'), '');
  return RegExp(r'^(?:\+?91|0)?([6-9]\d{9})$').firstMatch(number)?.group(1);
}

class DemoMobileField extends StatelessWidget {
  const DemoMobileField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.phone,
    decoration: InputDecoration(
      labelText: context.l10n.authMobile,
      hintText: context.l10n.sharedUi_phoneHint,
      helperText: context.l10n.demoCode,
      helperMaxLines: 2,
    ),
  );
}

// Each dialog owns one attempt. The phone and code never enter the auth API.
Future<bool> confirmDemoMobileOtp(
  BuildContext context, {
  required String mobile,
  required String action,
}) async {
  final code = (100000 + Random.secure().nextInt(900000)).toString();
  final form = GlobalKey<FormState>();
  final l = context.l10n;
  return await showDialog<bool>(
        context: context,
        builder: (dialog) {
          void verify() {
            if (form.currentState!.validate() &&
                ModalRoute.of(dialog)!.isCurrent) {
              Navigator.pop(dialog, true);
            }
          }

          return AlertDialog(
            scrollable: true,
            title: Text(l.authEnterOtp),
            content: Form(
              key: form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('+91 •••••• ${mobile.substring(6)}'),
                  const SizedBox(height: 8),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      code,
                      key: const ValueKey('auth-demo-code'),
                      style: Theme.of(dialog).textTheme.headlineMedium
                          ?.copyWith(
                            color: AppColors.primaryDark,
                            letterSpacing: 4,
                          ),
                    ),
                  ),
                  Text(l.demoCode, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('auth-otp'),
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: InputDecoration(
                      labelText: l.authEnterOtp,
                      errorMaxLines: 3,
                    ),
                    validator: (value) =>
                        value == code ? null : l.authOtpMismatch,
                    onFieldSubmitted: (_) => verify(),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog, false),
                child: Text(l.cancel),
              ),
              FilledButton(onPressed: verify, child: Text(action)),
            ],
          );
        },
      ) ??
      false;
}
