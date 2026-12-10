import 'package:re_view_front/shared/widgets/product_review_metrics.dart';
import 'package:re_view_front/shared/presentation/analysis_formatters.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/features/settings/presentation/providers/settings_providers.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/cart/domain/entities/cart_item.dart';
import 'package:re_view_front/shared/presentation/product_formatters.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/app_network_image.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isUpdating,
    required this.onToggleSelect,
    required this.onQuantityChanged,
    required this.onRemove,
    required this.onMoveToWishlist,
    required this.onSaveForLater,
  });

  final CartItem item;
  final bool isSelected;
  final bool isUpdating;
  final VoidCallback onToggleSelect;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onRemove;
  final VoidCallback onMoveToWishlist;
  final VoidCallback onSaveForLater;

  @override
  Widget build(BuildContext context) {
    final rtiColor = item.analysisDisplay.isV2
        ? item.analysisDisplay.color
        : item.rtiColor == null
        ? AppColors.textTertiary
        : colorFromHex(item.rtiColor!);
    final isMobile = MediaQuery.sizeOf(context).width < 600;

    final header = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: isSelected,
          onChanged: (_) => onToggleSelect(),
          semanticLabel: AppLocalizations.of(context).cartSelectItem(item.name),
          activeColor: AppColors.primary,
          checkColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          side: const BorderSide(color: AppColors.borderStrong, width: 1.5),
        ),
        const SizedBox(width: AppSpacing.sm),
        _ProductImage(item: item),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: isMobile
              ? _ProductInfo(item: item, rtiColor: rtiColor)
              : _DesktopContent(
                  item: item,
                  rtiColor: rtiColor,
                  isUpdating: isUpdating,
                  onQuantityChanged: onQuantityChanged,
                  onRemove: onRemove,
                  onMoveToWishlist: onMoveToWishlist,
                  onSaveForLater: onSaveForLater,
                ),
        ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryLight.withValues(alpha: 0.4)
            : AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  header,
                  const SizedBox(height: AppSpacing.sm),
                  _MobileContent(
                    item: item,
                    rtiColor: rtiColor,
                    isUpdating: isUpdating,
                    onQuantityChanged: onQuantityChanged,
                    onRemove: onRemove,
                    onMoveToWishlist: onMoveToWishlist,
                    onSaveForLater: onSaveForLater,
                  ),
                ],
              )
            : header,
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 100,
      // 배지는 이미지 위에 겹치지 않고 정보 영역에 둔다.
      child: AppNetworkImage(
        url: item.imageUrl,
        thumbnailWidth: 240,
        borderRadius: AppRadius.small,
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isReview = label.contains('Re:view') || label.contains('추천');
    return DecoratedBox(
      decoration: BoxDecoration(
        color: isReview ? AppColors.primary : const Color(0xFFFF6B35),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.onPrimary,
            fontWeight: FontWeight.w900,
            fontSize: AppFontSize.labelSmall,
          ),
        ),
      ),
    );
  }
}

class _ProductInfo extends ConsumerWidget {
  const _ProductInfo({required this.item, required this.rtiColor});

  final CartItem item;
  final Color rtiColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rtiLabelStyle = ref.watch(
      confirmedDisplayPreferencesProvider.select(
        (value) => value?.rtiLabelStyle,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (item.platform != null || item.badge != null)
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xxs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (item.platform != null)
                Text(
                  item.platform!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.labelSmall,
                  ),
                ),
              if (item.badge != null) _BadgeChip(label: item.badge!),
            ],
          ),
        const SizedBox(height: 2),
        InkWell(
          onTap: () => context.go(item.detailPath, extra: item.routeContext),
          child: Text(
            item.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: AppFontSize.bodyMedium,
              height: 1.3,
            ),
          ),
        ),
        if (item.variant != null) ...[
          const SizedBox(height: AppSpacing.xxs),
          _VariantChip(label: item.variant!),
        ],
        const SizedBox(height: AppSpacing.xs),
        ProductReviewMetrics(
          rating: item.avgRating ?? item.summary?.product.rating,
          reviewCount: item.reviewCount ?? item.summary?.product.reviewCount,
          analysis: item.analysisDisplay,
          showRti: rtiLabelStyle != 'NONE',
          largeRti: rtiLabelStyle == 'BADGE_LARGE',
          analyzedReviewCount: item.summary?.catalogAnalysis?.reviewCount,
        ),
      ],
    );
  }
}

class _VariantChip extends StatelessWidget {
  const _VariantChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: 2,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w700,
            fontSize: AppFontSize.labelSmall,
          ),
        ),
      ),
    );
  }
}

class _PriceSection extends StatelessWidget {
  const _PriceSection({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          item.price == null
              ? AppLocalizations.of(context).homePriceUnavailable
              : formatSearchPrice(item.price!),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
            fontSize: AppFontSize.titleMedium,
          ),
        ),
        if (item.priceDropAmount != null && item.priceDropAmount! > 0) ...[
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.arrow_downward,
                color: AppColors.error,
                size: 12,
              ),
              Text(
                AppLocalizations.of(
                  context,
                ).cartPriceReduction(formatSearchPrice(item.priceDropAmount!)),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w700,
                  fontSize: AppFontSize.labelSmall,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  const _QuantitySelector({
    required this.quantity,
    required this.maxQuantity,
    required this.isUpdating,
    required this.onChanged,
  });

  final int quantity;
  final int maxQuantity;
  final bool isUpdating;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    if (isUpdating) {
      return const SizedBox(
        width: 88,
        height: 32,
        child: Center(
          child: SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderStrong),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QtyButton(
            icon: Icons.remove,
            tooltip: l10n.cartDecreaseQuantity,
            onPressed: quantity > 1 ? () => onChanged(quantity - 1) : null,
          ),
          Container(
            width: 36,
            height: 32,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              border: Border.symmetric(
                vertical: BorderSide(color: AppColors.borderStrong),
              ),
            ),
            child: Text(
              '$quantity',
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
          ),
          _QtyButton(
            icon: Icons.add,
            tooltip: l10n.cartIncreaseQuantity,
            onPressed: quantity < maxQuantity
                ? () => onChanged(quantity + 1)
                : null,
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 32,
      child: IconButton(
        tooltip: tooltip,
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 16),
        onPressed: onPressed,
        color: onPressed == null
            ? AppColors.textTertiary
            : AppColors.textPrimary,
      ),
    );
  }
}

class _ShippingInfo extends StatelessWidget {
  const _ShippingInfo({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  child: Text(
                    AppLocalizations.of(context).cartShippingConditions,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
                      fontSize: AppFontSize.labelSmall,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (item.estimatedDelivery != null) ...[
          const SizedBox(height: 2),
          Text(
            AppLocalizations.of(
              context,
            ).cartEstimatedArrival(item.estimatedDelivery.toString()),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: AppFontSize.labelSmall,
            ),
          ),
        ],
        if (item.isLowStock) ...[
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: AppColors.warning,
                size: 12,
              ),
              const SizedBox(width: 2),
              Text(
                AppLocalizations.of(
                  context,
                ).cartStockRemaining(item.stockCount!),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.warning,
                  fontWeight: FontWeight.w700,
                  fontSize: AppFontSize.labelSmall,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _ItemActions extends StatelessWidget {
  const _ItemActions({
    required this.onSaveForLater,
    required this.onMoveToWishlist,
    required this.onRemove,
  });

  final VoidCallback onSaveForLater;
  final VoidCallback onMoveToWishlist;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: AppSpacing.xs,
      children: [
        _ActionButton(
          icon: Icons.bookmark_border,
          label: AppLocalizations.of(context).cartSaveLater,
          onTap: onSaveForLater,
        ),
        _ActionButton(
          icon: Icons.favorite_border,
          label: AppLocalizations.of(context).externalWishAdd,
          onTap: onMoveToWishlist,
        ),
        _ActionButton(
          icon: Icons.delete_outline,
          label: AppLocalizations.of(context).cartDelete,
          onTap: onRemove,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xxs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: AppColors.textSecondary),
            const SizedBox(width: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w700,
                fontSize: AppFontSize.labelSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopContent extends StatelessWidget {
  const _DesktopContent({
    required this.item,
    required this.rtiColor,
    required this.isUpdating,
    required this.onQuantityChanged,
    required this.onRemove,
    required this.onMoveToWishlist,
    required this.onSaveForLater,
  });

  final CartItem item;
  final Color rtiColor;
  final bool isUpdating;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onRemove;
  final VoidCallback onMoveToWishlist;
  final VoidCallback onSaveForLater;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _ProductInfo(item: item, rtiColor: rtiColor),
        ),
        const SizedBox(width: AppSpacing.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _PriceSection(item: item),
            const SizedBox(height: AppSpacing.xs),
            _QuantitySelector(
              quantity: item.quantity,
              maxQuantity: item.maxQuantity,
              isUpdating: isUpdating,
              onChanged: onQuantityChanged,
            ),
            const SizedBox(height: AppSpacing.xs),
            _ShippingInfo(item: item),
            const SizedBox(height: AppSpacing.xs),
            _ItemActions(
              onSaveForLater: onSaveForLater,
              onMoveToWishlist: onMoveToWishlist,
              onRemove: onRemove,
            ),
          ],
        ),
      ],
    );
  }
}

class _MobileContent extends StatelessWidget {
  const _MobileContent({
    required this.item,
    required this.rtiColor,
    required this.isUpdating,
    required this.onQuantityChanged,
    required this.onRemove,
    required this.onMoveToWishlist,
    required this.onSaveForLater,
  });

  final CartItem item;
  final Color rtiColor;
  final bool isUpdating;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onRemove;
  final VoidCallback onMoveToWishlist;
  final VoidCallback onSaveForLater;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _PriceSection(item: item),
            _QuantitySelector(
              quantity: item.quantity,
              maxQuantity: item.maxQuantity,
              isUpdating: isUpdating,
              onChanged: onQuantityChanged,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        _ShippingInfo(item: item),
        const SizedBox(height: AppSpacing.xs),
        _ItemActions(
          onSaveForLater: onSaveForLater,
          onMoveToWishlist: onMoveToWishlist,
          onRemove: onRemove,
        ),
      ],
    );
  }
}
