import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_item.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';

enum WishlistSortOption {
  recent,
  priceLow,
  priceHigh,
  rti,
  reviewCount;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    WishlistSortOption.recent => l10n.wishlistSortRecent,
    WishlistSortOption.priceLow => l10n.wishlistSortPriceLow,
    WishlistSortOption.priceHigh => l10n.wishlistSortPriceHigh,
    WishlistSortOption.rti => l10n.wishlistSortRti,
    WishlistSortOption.reviewCount => l10n.wishlistSortReviewCount,
  };
}

enum WishlistFilterOption {
  all,
  priceDrop,
  rti,
  lowestPrice,
  brand,
  category;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    WishlistFilterOption.all => l10n.wishlistFilterAll,
    WishlistFilterOption.priceDrop => l10n.wishlistFilterPriceDrop,
    WishlistFilterOption.rti => l10n.wishlistFilterRti,
    WishlistFilterOption.lowestPrice => l10n.wishlistFilterLowestPrice,
    WishlistFilterOption.brand => l10n.wishlistShoppingMall,
    WishlistFilterOption.category => l10n.wishlistFilterCategory,
  };
}

class WishlistFilterBar extends StatelessWidget {
  const WishlistFilterBar({
    super.key,
    required this.items,
    required this.selectedFilter,
    required this.sortOption,
    required this.onFilterSelected,
    required this.onSortChanged,
  });

  final List<WishlistItem> items;
  final WishlistFilterOption selectedFilter;
  final WishlistSortOption sortOption;
  final ValueChanged<WishlistFilterOption> onFilterSelected;
  final ValueChanged<WishlistSortOption> onSortChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final priceDropCount = items.where((i) => i.isPriceDrop).length;

    final filters = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final filter in WishlistFilterOption.values)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.xs),
              child: _FilterChip(
                label: filter.localizedLabel(l10n),
                badge:
                    filter == WishlistFilterOption.priceDrop &&
                        priceDropCount > 0
                    ? priceDropCount
                    : null,
                selected: selectedFilter == filter,
                onSelected: () {
                  if (filter == WishlistFilterOption.priceDrop &&
                      !items.any((item) => item.hasPriceDropInformation)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.of(
                            context,
                          ).wishlistPriceComparisonUnavailable,
                        ),
                      ),
                    );
                    return;
                  }
                  onFilterSelected(filter);
                },
              ),
            ),
        ],
      ),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final scaledLabelSize = MediaQuery.textScalerOf(context).scale(12);
        if (constraints.maxWidth < 360 * scaledLabelSize / 12) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              filters,
              const SizedBox(height: AppSpacing.xs),
              _SortDropdown(
                value: sortOption,
                onChanged: onSortChanged,
                isExpanded: true,
              ),
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: filters),
            const SizedBox(width: AppSpacing.sm),
            _SortDropdown(value: sortOption, onChanged: onSortChanged),
          ],
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.badge,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    final chip = ChoiceChip(
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.primary,
      shape: const StadiumBorder(),
      side: WidgetStateBorderSide.resolveWith(
        (states) => states.contains(WidgetState.focused)
            ? const BorderSide(color: AppColors.primaryDark, width: 2)
            : BorderSide(
                color: selected ? AppColors.primary : AppColors.borderStrong,
              ),
      ),
      labelPadding: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: selected ? AppColors.onPrimary : AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (badge != null && badge! > 0) ...[
            const SizedBox(width: AppSpacing.xxs),
            DecoratedBox(
              decoration: BoxDecoration(
                color: selected ? AppColors.onPrimary : AppColors.error,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xxs,
                  vertical: 1,
                ),
                child: Text(
                  '$badge',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: selected ? AppColors.error : AppColors.onPrimary,
                    fontWeight: FontWeight.w900,
                    fontSize: AppFontSize.labelSmall,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );

    return Focus(
      canRequestFocus: false,
      includeSemantics: false,
      onFocusChange: (hasFocus) {
        if (hasFocus) _revealInFilterRow(context);
      },
      child: chip,
    );
  }

  void _revealInFilterRow(BuildContext context) {
    final position = Scrollable.maybeOf(
      context,
      axis: Axis.horizontal,
    )?.position;
    final target = context.findRenderObject();
    if (position == null ||
        !position.hasContentDimensions ||
        target == null ||
        !target.attached) {
      return;
    }

    position.ensureVisible(
      target,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
    position.ensureVisible(
      target,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    );
  }
}

class _SortDropdown extends StatelessWidget {
  const _SortDropdown({
    required this.value,
    required this.onChanged,
    this.isExpanded = false,
  });

  final WishlistSortOption value;
  final ValueChanged<WishlistSortOption> onChanged;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.small,
        border: Border.all(color: AppColors.borderStrong),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<WishlistSortOption>(
            value: value,
            isExpanded: isExpanded,
            isDense: true,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            items: WishlistSortOption.values
                .map(
                  (opt) => DropdownMenuItem(
                    value: opt,
                    child: Text(
                      opt.localizedLabel(l10n),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ),
    );
  }
}
