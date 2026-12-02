import 'package:re_view_front/shared/widgets/empty_state_view.dart';
import 'package:re_view_front/shared/widgets/list_row_skeleton.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:re_view_front/features/price_watch/presentation/widgets/price_watch_section.dart';
import 'package:re_view_front/features/notifications/presentation/widgets/notification_settings_summary.dart';
import 'package:re_view_front/app/router/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/features/notifications/domain/entities/app_notification.dart';
import 'package:re_view_front/features/notifications/presentation/notification_target.dart';
import 'package:re_view_front/features/notifications/presentation/providers/notification_providers.dart';
import 'package:re_view_front/features/notifications/presentation/view_models/notification_list_state.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/extensions/context_extensions.dart';
import 'package:re_view_front/shared/widgets/app_content_view.dart';
import 'package:re_view_front/shared/widgets/error_view.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  bool _priceMode = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(notificationListViewModelProvider);
    final vm = ref.read(notificationListViewModelProvider.notifier);
    final retry = state.isLoading || state.isLoadingMore || state.isMutating
        ? null
        : vm.retry;

    final scrollView = NotificationListener<ScrollNotification>(
      // 바닥 근처까지 스크롤하면 다음 페이지를 불러온다.
      onNotification: (notification) {
        if (!_priceMode &&
            notification.depth == 0 &&
            notification.metrics.axis == Axis.vertical &&
            notification.metrics.extentAfter < 400) {
          vm.loadMore();
        }
        return false;
      },
      child: CustomScrollView(
        physics: kIsWeb ? null : const AlwaysScrollableScrollPhysics(),
        key: PageStorageKey(_priceMode ? 'price-alerts' : 'all-notifications'),
        slivers: [
          SliverToBoxAdapter(
            child: AppContentView(
              maxWidth: 840,
              padding: EdgeInsets.fromLTRB(
                context.isMobile ? AppSpacing.md : AppSpacing.xxl,
                context.isMobile ? AppSpacing.lg : AppSpacing.xl,
                context.isMobile ? AppSpacing.md : AppSpacing.xxl,
                AppSpacing.xxxl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final title = Text(
                        l10n.notificationsTitle,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                      );
                      final markAll = TextButton.icon(
                        onPressed:
                            !_priceMode &&
                                !state.isLoading &&
                                !state.isLoadingMore &&
                                !state.isMutating
                            ? vm.markAllRead
                            : null,
                        icon: const Icon(Icons.done_all_rounded, size: 18),
                        label: Text(l10n.notificationsMarkAllRead),
                      );
                      const labelSize = 14.0;
                      final scaledLabelSize = MediaQuery.textScalerOf(
                        context,
                      ).scale(labelSize);
                      if (constraints.maxWidth <
                          320 * scaledLabelSize / labelSize) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            title,
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: markAll,
                            ),
                          ],
                        );
                      }
                      return Row(
                        children: [
                          Expanded(child: title),
                          markAll,
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: Text(
                          AppLocalizations.of(context).notificationsAll,
                        ),
                        selected: !_priceMode,
                        onSelected: (_) => setState(() => _priceMode = false),
                      ),
                      ChoiceChip(
                        label: Text(
                          AppLocalizations.of(context).notificationsPriceAlerts,
                        ),
                        selected: _priceMode,
                        onSelected: (_) => setState(() => _priceMode = true),
                      ),
                    ],
                  ),
                  if (!_priceMode) ...[
                    Wrap(
                      spacing: 8,
                      children: [
                        TextButton.icon(
                          onPressed: state.isLoading || state.isMutating
                              ? null
                              : vm.refresh,
                          icon: const Icon(Icons.refresh),
                          label: Text(
                            AppLocalizations.of(context).adminRefresh,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => context.push(RoutePaths.settings),
                          icon: const Icon(Icons.settings_outlined),
                          label: Text(
                            AppLocalizations.of(context).settingsNotifications,
                          ),
                        ),
                      ],
                    ),
                    ExpansionTile(
                      title: Text(
                        AppLocalizations.of(context).notificationsSavedSettings,
                      ),
                      childrenPadding: EdgeInsets.all(12),
                      children: [NotificationSettingsSummary()],
                    ),
                    if (state.errorMessage != null &&
                        state.items.isNotEmpty) ...[
                      Text(
                        state.errorMessage!,
                        style: const TextStyle(color: AppColors.error),
                      ),
                      TextButton(
                        onPressed: retry,
                        child: Text(AppLocalizations.of(context).actionRetry),
                      ),
                    ],
                    if (!state.isLast &&
                        !state.isLoading &&
                        state.errorMessage == null)
                      TextButton(
                        onPressed: state.isLoadingMore || state.isMutating
                            ? null
                            : vm.loadMore,
                        child: Text(
                          AppLocalizations.of(context).notificationsMore,
                        ),
                      ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              MediaQuery.sizeOf(context).width > 872
                  ? (MediaQuery.sizeOf(context).width - 840) / 2
                  : 16,
              0,
              MediaQuery.sizeOf(context).width > 872
                  ? (MediaQuery.sizeOf(context).width - 840) / 2
                  : 16,
              32,
            ),
            sliver: _priceMode
                ? const PriceWatchSliver()
                : _Body(
                    state: state,
                    onRetry: retry,
                    onTap: (notification) {
                      vm.markRead(notification.id);
                      final route = notificationRoute(notification.targetUrl);
                      if (route != null) {
                        context.push(route);
                      } else if (notification.targetUrl != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              AppLocalizations.of(
                                context,
                              ).notificationsTargetUnsupported,
                            ),
                          ),
                        );
                      }
                    },
                  ),
          ),
        ],
      ),
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: kIsWeb || _priceMode
          ? scrollView
          : RefreshIndicator(
              onRefresh: () async {
                await vm.refresh();
              },
              child: scrollView,
            ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.state,
    required this.onRetry,
    required this.onTap,
  });

  final NotificationListState state;
  final VoidCallback? onRetry;
  final ValueChanged<AppNotification> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (state.isLoading && state.items.isEmpty) {
      return SliverToBoxAdapter(
        child: const ListLoadingSkeleton(
          leadingSize: 36,
          lineCount: 3,
          card: false,
        ),
      );
    }
    if (state.errorMessage != null && state.items.isEmpty) {
      return SliverToBoxAdapter(
        child: SizedBox(
          height: 320,
          child: AppErrorView(message: state.errorMessage!, onRetry: onRetry),
        ),
      );
    }
    if (state.items.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyStateView(
          title: l10n.notificationsEmpty,
          message: l10n.notificationsEmptyBody,
        ),
      );
    }

    return SliverList.separated(
      itemCount: state.items.length + (state.isLoadingMore ? 1 : 0),
      separatorBuilder: (_, _) =>
          const Divider(height: 1, color: AppColors.border),
      itemBuilder: (context, index) => index == state.items.length
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            )
          : _NotificationTile(
              key: ValueKey(state.items[index].id),
              notification: state.items[index],
              onTap: () => onTap(state.items[index]),
            ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = _iconFor(notification.type);
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: notification.isRead ? AppColors.surface : AppColors.primaryLight,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: textTheme.titleSmall?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: notification.isRead
                                  ? FontWeight.w500
                                  : FontWeight.w700,
                            ),
                          ),
                        ),
                        if (!notification.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    if (notification.message.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        notification.message,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      [
                        if (notification.typeDescription.isNotEmpty)
                          notification.typeDescription,
                        _formatSentAt(context, notification.createdAt),
                      ].join(' · '),
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  (IconData, Color) _iconFor(String type) {
    if (type.startsWith('REPORT_')) {
      return (Icons.flag_outlined, AppColors.warning);
    }
    if (type.startsWith('ANALYSIS_FEEDBACK_')) {
      return (Icons.feedback_outlined, AppColors.info);
    }
    return switch (type) {
      'ANALYSIS_COMPLETE' => (Icons.task_alt_rounded, AppColors.success),
      'ANALYSIS_FAILED' => (Icons.error_outline_rounded, AppColors.error),
      'RISKY_PRODUCT_DETECTED' => (
        Icons.warning_amber_rounded,
        AppColors.error,
      ),
      _ => (Icons.campaign_outlined, AppColors.primary),
    };
  }

  String _formatSentAt(BuildContext context, DateTime? date) {
    if (date == null) return '';
    final local = date.toLocal();
    final l10n = AppLocalizations.of(context);
    final timeFormat = MediaQuery.alwaysUse24HourFormatOf(context)
        ? DateFormat.Hm(l10n.localeName)
        : DateFormat(l10n.notificationsTime12HourPattern, l10n.localeName);
    return l10n.notificationsSentAt(local, timeFormat.format(local));
  }
}
