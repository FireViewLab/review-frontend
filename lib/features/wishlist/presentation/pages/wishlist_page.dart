import 'package:re_view_front/shared/widgets/product_card_layout.dart';
import 'package:re_view_front/shared/widgets/empty_state_view.dart';
import 'package:re_view_front/shared/widgets/list_row_skeleton.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:re_view_front/app/router/route_paths.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/core/analysis/analysis_score_order.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_item.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_summary.dart';
import 'package:re_view_front/features/wishlist/presentation/providers/wishlist_providers.dart';
import 'package:re_view_front/features/wishlist/presentation/view_models/wishlist_state.dart';
import 'package:re_view_front/features/wishlist/presentation/widgets/wishlist_filter_bar.dart';
import 'package:re_view_front/features/wishlist/presentation/widgets/wishlist_product_card.dart';
import 'package:re_view_front/features/wishlist/presentation/widgets/wishlist_summary_card.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/extensions/context_extensions.dart';
import 'package:re_view_front/shared/widgets/error_view.dart';
import 'package:re_view_front/shared/widgets/shimmer_box.dart';
import 'package:re_view_front/shared/widgets/sliver_width_builder.dart';

class WishlistPage extends ConsumerStatefulWidget {
  const WishlistPage({super.key});

  @override
  ConsumerState<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends ConsumerState<WishlistPage> {
  WishlistFilterOption _selectedFilter = WishlistFilterOption.all;
  WishlistSortOption _sortOption = WishlistSortOption.recent;
  String? _facet;

  Future<void> _removeItem(int productId) async {
    final session = ref.read(authSessionProvider);
    final result = await ref
        .read(wishlistViewModelProvider.notifier)
        .removeItem(productId);
    if (!mounted ||
        ref.read(authSessionProvider) != session ||
        result is! Success<void>) {
      return;
    }
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.wishlistRemoved),
        action: SnackBarAction(
          label: l.actionUndo,
          onPressed: () async {
            if (!messenger.mounted ||
                container.read(authSessionProvider) != session) {
              return;
            }
            final restored = await container
                .read(wishlistViewModelProvider.notifier)
                .restoreItem(productId);
            if (!messenger.mounted ||
                container.read(authSessionProvider) != session) {
              return;
            }
            if (restored is! Success<void>) {
              final message = restored is FailureResult<void>
                  ? restored.failure.message
                  : l.failureMessageUnknown;
              messenger.hideCurrentSnackBar();
              messenger.showSnackBar(SnackBar(content: Text(message)));
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wishlistState = ref.watch(wishlistViewModelProvider);

    final scrollView = CustomScrollView(
      physics: kIsWeb ? null : const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverWidthBuilder(
          builder: (context, width) {
            final edge = context.isMobile ? AppSpacing.md : AppSpacing.xxl;
            final inset =
                ((width - 1760) / 2).clamp(0.0, double.infinity) + edge;
            return SliverPadding(
              padding: EdgeInsets.fromLTRB(
                inset,
                AppSpacing.lg,
                inset,
                AppSpacing.xxxl,
              ),
              sliver: switch (wishlistState) {
                WishlistLoading() || WishlistInitial() =>
                  const SliverToBoxAdapter(child: _WishlistGridSkeleton()),
                WishlistFailure(:final failure) => SliverToBoxAdapter(
                  child: SizedBox(
                    height: 320,
                    child: AppErrorView(
                      failure: failure,
                      onRetry: () =>
                          ref.read(wishlistViewModelProvider.notifier).load(),
                    ),
                  ),
                ),
                WishlistEmpty() => SliverToBoxAdapter(
                  child: _WishlistEmptyBody(
                    onGoHome: () => context.go(RoutePaths.home),
                  ),
                ),
                WishlistSuccess(
                  :final items,
                  :final summary,
                  :final togglingProductIds,
                  :final errorMessage,
                ) =>
                  _WishlistBody(
                    items: items,
                    summary: summary,
                    togglingProductIds: togglingProductIds,
                    selectedFilter: _selectedFilter,
                    sortOption: _sortOption,
                    facet: _facet,
                    errorMessage: errorMessage,
                    onRetry: () =>
                        ref.read(wishlistViewModelProvider.notifier).load(),
                    onFacetSelected: (value) => setState(() => _facet = value),
                    onFilterSelected: (f) => setState(() {
                      _selectedFilter = f;
                      _facet = null;
                      if (f == WishlistFilterOption.rti) {
                        _sortOption = WishlistSortOption.rti;
                      }
                      if (f == WishlistFilterOption.lowestPrice) {
                        _sortOption = WishlistSortOption.priceLow;
                      }
                    }),
                    onSortChanged: (s) => setState(() => _sortOption = s),
                    onRemove: _removeItem,
                  ),
              },
            );
          },
        ),
      ],
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: kIsWeb
          ? scrollView
          : RefreshIndicator(
              onRefresh: () async {
                await ref.read(wishlistViewModelProvider.notifier).load();
              },
              child: scrollView,
            ),
    );
  }
}

class _WishlistBody extends StatelessWidget {
  const _WishlistBody({
    required this.items,
    required this.summary,
    required this.togglingProductIds,
    required this.selectedFilter,
    required this.sortOption,
    required this.onFilterSelected,
    required this.onSortChanged,
    required this.onRemove,
    this.facet,
    this.errorMessage,
    required this.onRetry,
    required this.onFacetSelected,
  });

  final List<WishlistItem> items;
  final WishlistSummary summary;
  final Set<int> togglingProductIds;
  final WishlistFilterOption selectedFilter;
  final WishlistSortOption sortOption;
  final ValueChanged<WishlistFilterOption> onFilterSelected;
  final ValueChanged<WishlistSortOption> onSortChanged;
  final ValueChanged<int> onRemove;
  final String? facet;
  final String? errorMessage;
  final VoidCallback onRetry;
  final ValueChanged<String?> onFacetSelected;
  String _category(WishlistItem item) =>
      item.categoryDisplayName?.trim().isNotEmpty == true
      ? item.categoryDisplayName!
      : item.subCategory?.trim().isNotEmpty == true
      ? item.subCategory!
      : '미분류';
  String _platform(WishlistItem item) =>
      item.platform?.trim().isNotEmpty == true ? item.platform! : '쇼핑몰 정보 없음';
  int _comparePrice(WishlistItem a, WishlistItem b, {bool descending = false}) {
    if (a.price == null) return b.price == null ? 0 : 1;
    if (b.price == null) return -1;
    return descending
        ? b.price!.compareTo(a.price!)
        : a.price!.compareTo(b.price!);
  }

  List<WishlistItem> get _filtered {
    var result = switch (selectedFilter) {
      WishlistFilterOption.all || WishlistFilterOption.rti => [...items],
      WishlistFilterOption.priceDrop =>
        items.where((i) => i.isPriceDrop).toList(),
      WishlistFilterOption.lowestPrice => [
        ...items,
      ]..sort((a, b) => _comparePrice(a, b)),
      WishlistFilterOption.brand =>
        items.where((i) => facet == null || _platform(i) == facet).toList(),
      WishlistFilterOption.category =>
        items.where((i) => facet == null || _category(i) == facet).toList(),
    };

    if (selectedFilter == WishlistFilterOption.rti &&
        sortOption != WishlistSortOption.rti) {
      result = sortByAnalysisScore(result, (item) => item.analysisDisplay);
    }

    switch (sortOption) {
      case WishlistSortOption.recent:
        result.sort(
          (a, b) =>
              (b.savedAt ?? DateTime(0)).compareTo(a.savedAt ?? DateTime(0)),
        );
      case WishlistSortOption.priceLow:
        result.sort((a, b) => _comparePrice(a, b));
      case WishlistSortOption.priceHigh:
        result.sort((a, b) => _comparePrice(a, b, descending: true));
      case WishlistSortOption.rti:
        return sortByAnalysisScore(result, (item) => item.analysisDisplay);
      case WishlistSortOption.reviewCount:
        result.sort(
          (a, b) => (b.reviewCount ?? -1).compareTo(a.reviewCount ?? -1),
        );
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final displayItems = _filtered;
    final isMobile = context.isMobile;

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _WishlistPageHeader(totalCount: items.length),
              if (errorMessage != null) ...[
                Text(
                  errorMessage!,
                  style: const TextStyle(color: AppColors.error),
                ),
                TextButton(
                  onPressed: togglingProductIds.isEmpty ? onRetry : null,
                  child: Text(AppLocalizations.of(context).onboardingReload),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              if (!isMobile)
                WishlistSummaryCard(summary: summary, totalCount: items.length),
              if (!isMobile) const SizedBox(height: AppSpacing.md),
              WishlistFilterBar(
                items: items,
                selectedFilter: selectedFilter,
                sortOption: sortOption,
                onFilterSelected: onFilterSelected,
                onSortChanged: onSortChanged,
              ),
              if (selectedFilter == WishlistFilterOption.brand ||
                  selectedFilter == WishlistFilterOption.category)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(
                        AppLocalizations.of(context).wishlistFilterAll,
                      ),
                      selected: facet == null,
                      onSelected: (_) => onFacetSelected(null),
                    ),
                    for (final value in {
                      for (final item in items)
                        selectedFilter == WishlistFilterOption.brand
                            ? _platform(item)
                            : _category(item),
                    })
                      ChoiceChip(
                        label: Text(switch (value) {
                          '미분류' => AppLocalizations.of(
                            context,
                          ).wishlistUncategorized,
                          '쇼핑몰 정보 없음' => AppLocalizations.of(
                            context,
                          ).wishlistShopUnknown,
                          _ => value,
                        }),
                        selected: facet == value,
                        onSelected: (_) => onFacetSelected(value),
                      ),
                  ],
                ),
              const SizedBox(height: AppSpacing.md),
              if (isMobile)
                WishlistSummaryCard(summary: summary, totalCount: items.length),
              if (isMobile) const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
        if (displayItems.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
              child: Center(
                child: Text(
                  AppLocalizations.of(context).wishlistFilteredEmpty,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          )
        else
          _WishlistGrid(
            items: displayItems,
            togglingProductIds: togglingProductIds,
            onRemove: onRemove,
          ),
      ],
    );
  }
}

class _WishlistGrid extends StatelessWidget {
  const _WishlistGrid({
    required this.items,
    required this.togglingProductIds,
    required this.onRemove,
  });

  final List<WishlistItem> items;
  final Set<int> togglingProductIds;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final indicesById = {
      for (final (index, item) in items.indexed) item.productId: index,
    };
    return SliverWidthBuilder(
      builder: (context, width) {
        const textSize = 14.0;
        final scaledTextSize = MediaQuery.textScalerOf(context).scale(textSize);
        final textScale = scaledTextSize / textSize;
        final columns = _wishlistColumns(width, textScale);
        final cardWidth = (width - (columns - 1) * AppSpacing.sm) / columns;
        // Reserve space for the image, card details and actions up front so
        // the scroll viewport can locate rows without laying out preceding cards.
        final detailsLines = cardWidth < 190 * textScale ? 8 : 7;
        const detailsPaddingAndActions = 84;
        final detailsHeight =
            detailsPaddingAndActions + detailsLines * scaledTextSize * 1.25;
        return SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppSpacing.sm,
            mainAxisSpacing: AppSpacing.sm,
            mainAxisExtent:
                cardWidth / productCardImageAspectRatio + detailsHeight,
          ),
          itemCount: items.length,
          findChildIndexCallback: (key) =>
              key is ValueKey<int> ? indicesById[key.value] : null,
          itemBuilder: (context, index) {
            final item = items[index];
            return Align(
              key: ValueKey(item.productId),
              alignment: Alignment.topCenter,
              child: SizedBox(
                width: double.infinity,
                child: WishlistProductCard(
                  item: item,
                  isToggling: togglingProductIds.contains(item.productId),
                  onRemove: () => onRemove(item.productId),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

int _wishlistColumns(double width, double textScale) {
  final preferredColumns = switch (width) {
    >= 1300 => 6,
    >= 1000 => 5,
    >= 780 => 4,
    >= 560 => 3,
    _ => 2,
  };
  final minCardWidth = 156 * textScale.clamp(1, double.infinity);
  final columnsThatFit =
      ((width + AppSpacing.sm) / (minCardWidth + AppSpacing.sm)).floor();
  return columnsThatFit.clamp(1, preferredColumns);
}

class _WishlistPageHeader extends StatelessWidget {
  const _WishlistPageHeader({required this.totalCount});

  final int totalCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).wishlistTitle,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          AppLocalizations.of(context).wishlistSubtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: [
            const Icon(Icons.favorite, size: 14, color: AppColors.error),
            const SizedBox(width: AppSpacing.xxs),
            Text(
              AppLocalizations.of(context).wishlistCount(totalCount),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _WishlistEmptyBody extends StatelessWidget {
  const _WishlistEmptyBody({required this.onGoHome});
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return EmptyStateView(
      title: l10n.wishlistEmpty,
      message: l10n.wishlistEmptyDesc,
      primaryActionLabel: l10n.wishlistBrowse,
      onPrimaryAction: onGoHome,
    );
  }
}

class _WishlistGridSkeleton extends StatelessWidget {
  const _WishlistGridSkeleton();

  @override
  Widget build(BuildContext context) {
    return LoadingSkeleton(
      child: LayoutBuilder(
        builder: (context, constraints) => ProductCardRows(
          columns: _wishlistColumns(
            constraints.maxWidth,
            MediaQuery.textScalerOf(context).scale(14) / 14,
          ),
          itemCount: 6,
          itemBuilder: (context, _) => const _WishlistCardSkeleton(),
        ),
      ),
    );
  }
}

class _WishlistCardSkeleton extends StatelessWidget {
  const _WishlistCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AspectRatio(
              aspectRatio: productCardImageAspectRatio,
              child: ShimmerBox(),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: const ShimmerBox(width: 52, height: 11, radius: 3),
                  ),
                  const SizedBox(height: 4),
                  const SizedBox(height: 13, child: ShimmerBox(radius: 3)),
                  const SizedBox(height: 3),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: const ShimmerBox(width: 90, height: 13, radius: 3),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: const ShimmerBox(width: 64, height: 19, radius: 3),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: const [
                      ShimmerBox(width: 36, height: 36, radius: 6),
                      SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: SizedBox(
                          height: 36,
                          child: ShimmerBox(radius: 6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
