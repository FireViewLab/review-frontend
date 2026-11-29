import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/features/notifications/domain/entities/app_notification.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/features/notifications/domain/repositories/notification_repository.dart';
import 'package:re_view_front/features/notifications/presentation/providers/notification_providers.dart';
import 'package:re_view_front/features/notifications/presentation/view_models/notification_list_state.dart';

class NotificationListViewModel extends Notifier<NotificationListState> {
  static const _pageSize = 20;
  int _generation = 0;
  final Set<int> _readIds = {};

  NotificationRepository get _repository =>
      ref.read(notificationRepositoryProvider);

  @override
  NotificationListState build() {
    _generation++;
    _readIds.clear();
    final loggedIn = ref.watch(authSessionProvider).isLoggedIn;
    if (!loggedIn) return const NotificationListState(isLast: true);
    Future.microtask(() {
      if (ref.mounted) refresh();
    });
    return const NotificationListState(isLoading: true);
  }

  Future<void> refresh() async {
    if (!ref.mounted || !ref.read(isLoggedInProvider) || state.isMutating) {
      return;
    }
    final generation = ++_generation;
    state = state.copyWith(
      isLoading: true,
      isLoadingMore: false,
      clearLoadError: true,
      failedPage: false,
    );
    final result = await _repository.getNotifications(page: 0, size: _pageSize);
    if (!ref.mounted || generation != _generation) return;
    result.when(
      success: (page) => state = state.copyWith(
        items: _merge(page.items),
        page: 0,
        isLast: page.isLast,
        isLoading: false,
      ),
      failure: (f) =>
          state = state.copyWith(isLoading: false, loadError: f.message),
    );
    ref.invalidate(unreadNotificationCountProvider);
  }

  Future<void> loadMore() async {
    if (state.isLast ||
        state.isLoading ||
        state.isLoadingMore ||
        state.isMutating ||
        state.errorMessage != null) {
      return;
    }
    final generation = _generation;
    state = state.copyWith(isLoadingMore: true);
    final next = state.page + 1;
    final result = await _repository.getNotifications(
      page: next,
      size: _pageSize,
    );
    if (!ref.mounted || generation != _generation) return;
    result.when(
      success: (page) => state = state.copyWith(
        items: _merge([...state.items, ...page.items]),
        page: next,
        isLast: page.isLast,
        isLoadingMore: false,
        clearLoadError: true,
        failedPage: false,
      ),
      failure: (f) => state = state.copyWith(
        isLoadingMore: false,
        loadError: f.message,
        failedPage: true,
      ),
    );
  }

  UnreadNotificationCount get _unreadCount =>
      ref.read(unreadNotificationCountProvider.notifier);

  Future<void> retry() async {
    if (state.errorMessage == null ||
        state.isLoading ||
        state.isLoadingMore ||
        state.isMutating) {
      return;
    }
    final failedRead = state.readFailures.keys.lastOrNull;
    if (failedRead != null) {
      await markRead(failedRead);
    } else if (state.readFailures.containsKey(null)) {
      await markAllRead();
    } else if (state.failedPage) {
      await _retryMore();
    } else {
      await refresh();
    }
  }

  Future<void> _retryMore() async {
    state = state.copyWith(clearLoadError: true, failedPage: false);
    await loadMore();
  }

  List<AppNotification> _merge(List<AppNotification> items) {
    final unique = <int, AppNotification>{};
    for (final item in items) {
      unique[item.id] = _readIds.contains(item.id) ? item.withRead(true) : item;
    }
    return unique.values.toList();
  }

  Future<void> markRead(int id) async {
    if (state.isMarkingAll ||
        state.readingIds.contains(id) ||
        !ref.read(isLoggedInProvider)) {
      return;
    }
    final wasUnread = state.items.any((n) => n.id == id && !n.isRead);
    if (!wasUnread && !state.readFailures.containsKey(id)) return;

    final generation = _generation;
    final count = _unreadCount;
    final addedReadId = _readIds.add(id);
    state = state.copyWith(
      items: wasUnread ? _withRead({id}, read: true) : null,
      readingIds: {...state.readingIds, id},
      readFailures: {...state.readFailures}..remove(id),
    );
    final result = await _repository.markRead(id);
    // The persistent badge refreshes even when navigation disposed this list.
    count.synchronize();
    if (!ref.mounted || generation != _generation) return;

    final remaining = state.readingIds.difference({id});
    result.when(
      success: (_) => state = state.copyWith(readingIds: remaining),
      failure: (f) {
        if (addedReadId) _readIds.remove(id);
        state = state.copyWith(
          items: wasUnread ? _withRead({id}, read: false) : null,
          readingIds: remaining,
          readFailures: {...state.readFailures, id: f.message},
        );
      },
    );
  }

  Future<void> markAllRead() async {
    if (state.isMutating ||
        state.isLoading ||
        state.isLoadingMore ||
        !ref.read(isLoggedInProvider)) {
      return;
    }
    final generation = _generation;
    final count = _unreadCount;
    final unreadIds = {
      for (final n in state.items)
        if (!n.isRead) n.id,
    };
    state = state.copyWith(
      items: _withRead(unreadIds, read: true),
      isMarkingAll: true,
      readFailures: {...state.readFailures}..remove(null),
    );
    final result = await _repository.markAllRead();
    count.synchronize();
    if (!ref.mounted || generation != _generation) return;
    result.when(
      success: (_) {
        _readIds.addAll(unreadIds);
        state = state.copyWith(isMarkingAll: false, readFailures: const {});
      },
      failure: (f) => state = state.copyWith(
        items: _withRead(unreadIds, read: false),
        isMarkingAll: false,
        readFailures: {...state.readFailures, null: f.message},
      ),
    );
  }

  /// Leaves notifications outside [ids] in their current read state.
  List<AppNotification> _withRead(Set<int> ids, {required bool read}) => [
    for (final item in state.items)
      if (ids.contains(item.id)) item.withRead(read) else item,
  ];
}
