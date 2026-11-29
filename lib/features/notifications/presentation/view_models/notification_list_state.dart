import 'package:re_view_front/features/notifications/domain/entities/app_notification.dart';

class NotificationListState {
  const NotificationListState({
    this.items = const [],
    this.page = 0,
    this.isLast = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.loadError,
    this.readFailures = const {},
    this.failedPage = false,
    this.readingIds = const {},
    this.isMarkingAll = false,
  });

  final List<AppNotification> items;

  /// 마지막으로 불러온 페이지 번호.
  final int page;
  final bool isLast;
  final bool isLoading;
  final bool isLoadingMore;
  final String? loadError;

  /// Failed read requests in the order they failed. A null ID means mark all.
  final Map<int?, String> readFailures;
  String? get errorMessage => readFailures.values.lastOrNull ?? loadError;
  final bool failedPage;
  final Set<int> readingIds;
  final bool isMarkingAll;
  bool get isMutating => readingIds.isNotEmpty || isMarkingAll;

  bool get hasUnread => items.any((n) => !n.isRead);

  NotificationListState copyWith({
    List<AppNotification>? items,
    int? page,
    bool? isLast,
    bool? isLoading,
    bool? isLoadingMore,
    String? loadError,
    bool clearLoadError = false,
    Map<int?, String>? readFailures,
    bool? failedPage,
    Set<int>? readingIds,
    bool? isMarkingAll,
  }) {
    return NotificationListState(
      items: items ?? this.items,
      page: page ?? this.page,
      isLast: isLast ?? this.isLast,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadError: clearLoadError ? null : (loadError ?? this.loadError),
      readFailures: readFailures ?? this.readFailures,
      failedPage: failedPage ?? this.failedPage,
      readingIds: readingIds ?? this.readingIds,
      isMarkingAll: isMarkingAll ?? this.isMarkingAll,
    );
  }
}
