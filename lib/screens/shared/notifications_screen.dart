import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/utils/formatters.dart';
import '../../l10n/l10n.dart';
import '../../models/notification_model.dart';
import '../../models/user_model.dart';
import '../../providers/app_providers.dart';
import '../../providers/auth_provider.dart';
import '../../providers/freight_provider.dart';
import '../../widgets/common.dart';
import '../../widgets/pickers.dart';

enum _NotificationFilter { all, unread }

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key, this.role, this.showBack = true});

  /// When omitted, use the signed-in role or the role selected on welcome.
  final UserRole? role;

  /// Bottom-tab versions render without a back arrow.
  final bool showBack;

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  _NotificationFilter _filter = _NotificationFilter.all;

  void _open(AppNotification notification, UserRole role) {
    ref.read(freightProvider.notifier).markNotificationRead(notification.id);
    if (notification.requestId != null && role == UserRole.requester) {
      context.push('/requester/request/${notification.requestId}');
      return;
    }
    if (notification.tripId != null) {
      context.push('/porter/trips/${notification.tripId}');
      return;
    }
    if (notification.requestId != null && role == UserRole.porter) {
      context.go('/porter/find');
      return;
    }
    showInfoDialog(
      context,
      title: notification.title,
      message: notification.message,
      icon: Icons.notifications_none_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final UserRole role =
        widget.role ??
        ref.watch(authControllerProvider).valueOrNull?.role ??
        ref.watch(roleProvider);
    final List<AppNotification> all =
        ref.watch(freightProvider).valueOrNull?.notificationsFor(role) ??
        const <AppNotification>[];
    final int unread = all.where((AppNotification item) => !item.isRead).length;
    final List<AppNotification> visible = _filter == _NotificationFilter.unread
        ? all.where((AppNotification item) => !item.isRead).toList()
        : all;
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: widget.showBack
          ? AppBar(
              title: Text(
                role == UserRole.porter
                    ? l10n.sharedUi_porterNotifications
                    : l10n.sharedUi_requesterNotifications,
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: unread == 0
                      ? null
                      : () {
                          ref
                              .read(freightProvider.notifier)
                              .markAllNotificationsRead(role);
                          showAppSnackBar(
                            context,
                            role == UserRole.porter
                                ? l10n.sharedUi_porterAlertsMarkedAsRead
                                : l10n.sharedUi_requesterAlertsMarkedAsRead,
                            icon: Icons.done_all_rounded,
                          );
                        },
                  child: Text(l10n.sharedUi_markAllRead),
                ),
              ],
            )
          : null,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            await simulateDelay(duration: const Duration(milliseconds: 550));
            if (!context.mounted) return;
            setState(() => _filter = _NotificationFilter.all);
            showAppSnackBar(context, context.l10n.sharedUi_notificationsRefreshed);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: widget.showBack
                ? const EdgeInsets.fromLTRB(20, 4, 20, 28)
                : AppSpacing.screen,
            children: <Widget>[
              if (!widget.showBack)
                PageIntro(
                  eyebrow: role == UserRole.porter
                      ? l10n.sharedUi_porterWorkspace
                      : l10n.sharedUi_requesterWorkspace,
                  title: l10n.sharedUi_notifications,
                  subtitle: unread == 0
                      ? l10n.sharedUi_allCaughtUp
                      : l10n.sharedUi_unreadUpdates(unread),
                  leadingIcon: Icons.notifications_active_rounded,
                  trailing: TextButton(
                    onPressed: unread == 0
                        ? null
                        : () {
                            ref
                                .read(freightProvider.notifier)
                                .markAllNotificationsRead(role);
                            showAppSnackBar(
                              context,
                              l10n.sharedUi_allAlertsMarkedAsRead,
                              icon: Icons.done_all_rounded,
                            );
                          },
                    child: Text(l10n.sharedUi_markAll),
                  ),
                ),
              if (!widget.showBack) const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: <Widget>[
                        for (final _NotificationFilter filter
                            in _NotificationFilter.values)
                          ChoiceChip(
                            label: Text(
                              filter == _NotificationFilter.all
                                  ? l10n.sharedUi_allCount(all.length)
                                  : l10n.sharedUi_unreadCount(unread),
                            ),
                            selected: _filter == filter,
                            onSelected: (_) => setState(() => _filter = filter),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  SoftChip(
                    label: role == UserRole.porter ? l10n.sharedUi_porter : l10n.sharedUi_requester,
                    icon: role == UserRole.porter
                        ? Icons.local_shipping_outlined
                        : Icons.storefront_outlined,
                    dense: true,
                    foreground: AppColors.secondary,
                    background: AppColors.softBlue,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (visible.isEmpty)
                EmptyState(
                  icon: unread == 0
                      ? Icons.notifications_off_outlined
                      : Icons.mark_email_read_outlined,
                  title: unread == 0
                      ? l10n.sharedUi_noNewNotifications
                      : l10n.sharedUi_nothingInThisFilter,
                  message: unread == 0
                      ? l10n.sharedUi_noNotificationsMessage
                      : l10n.sharedUi_filterReadMessage,
                  actionLabel: _filter == _NotificationFilter.unread
                      ? l10n.sharedUi_showAll
                      : null,
                  onAction: _filter == _NotificationFilter.unread
                      ? () => setState(() => _filter = _NotificationFilter.all)
                      : null,
                )
              else
                ...List<Widget>.generate(visible.length, (int index) {
                  final AppNotification notification = visible[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _NotificationTile(
                      notification: notification,
                      onTap: () => _open(notification, role),
                    ),
                  );
                }),
              const SizedBox(height: 8),
              if (all.isNotEmpty)
                Text(
                  l10n.sharedUi_demoNotificationsNote,
                  textAlign: TextAlign.center,
                  style: text.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    height: 1.5,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.notification, required this.onTap});

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final bool unread = !notification.isRead;
    return AppCard(
      onTap: onTap,
      elevated: false,
      padding: const EdgeInsets.all(13),
      color: unread ? AppColors.softGreen.withValues(alpha: 0.5) : Colors.white,
      borderColor: unread ? const Color(0xFFD5E8DC) : AppColors.border,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          NotificationIcon(kind: notification.kind, size: 40),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        notification.title,
                        style: text.titleSmall?.copyWith(
                          fontSize: 13.5,
                          fontWeight: unread
                              ? FontWeight.w800
                              : FontWeight.w700,
                        ),
                      ),
                    ),
                    if (unread) ...<Widget>[
                      const SizedBox(width: 6),
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  notification.message,
                  style: text.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    Text(
                      relativeTime(notification.createdAt),
                      style: text.labelSmall?.copyWith(
                        fontSize: 10,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      unread ? context.l10n.sharedUi_tapToOpen : context.l10n.sharedUi_read,
                      style: text.labelSmall?.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: unread ? AppColors.primary : AppColors.textMuted,
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: AppColors.textMuted,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
