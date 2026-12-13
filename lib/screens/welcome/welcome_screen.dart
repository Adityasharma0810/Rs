import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../l10n/l10n.dart';
import '../../models/user_model.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/common.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  UserRole _selected = UserRole.requester;

  void _continue() {
    ref.read(roleProvider.notifier).setRole(_selected);
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: RaahSetuLockup(size: 40),
                  ),
                  const SizedBox(height: 28),
                  Text(l10n.welcomeRolePrompt, style: text.headlineMedium),
                  const SizedBox(height: 16),
                  _RoleCard(
                    title: l10n.welcomeRequesterTitle,
                    subtitle: l10n.welcomeRequesterSubtitle,
                    icon: Icons.inventory_2_outlined,
                    selected: _selected == UserRole.requester,
                    onTap: () => setState(() => _selected = UserRole.requester),
                  ),
                  const SizedBox(height: 8),
                  _RoleCard(
                    title: l10n.welcomePorterTitle,
                    subtitle: l10n.welcomePorterSubtitle,
                    icon: Icons.local_shipping_outlined,
                    selected: _selected == UserRole.porter,
                    onTap: () => setState(() => _selected = UserRole.porter),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _continue,
                    child: Text(
                      _selected == UserRole.requester
                          ? l10n.welcomeContinueRequester
                          : l10n.welcomeContinuePorter,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: () => context.go('/login'),
                    child: Text(l10n.welcomeSignIn),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Semantics(
      selected: selected,
      button: true,
      child: AppCard(
        color: selected ? AppColors.softGreen : AppColors.surface,
        borderColor: selected ? AppColors.primary : AppColors.border,
        onTap: onTap,
        child: Row(
          children: <Widget>[
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: text.titleSmall),
                  const SizedBox(height: 3),
                  Text(subtitle, style: text.bodySmall),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              size: 20,
              color: selected ? AppColors.primary : AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
