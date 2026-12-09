import 'package:re_view_front/shared/widgets/rti_badge.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_detail.dart';
import 'package:re_view_front/shared/presentation/product_formatters.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({super.key, required this.detail});

  final ProductDetail detail;

  @override
  Widget build(BuildContext context) {
    final rtiColor = colorFromHex(detail.rtiColor);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (detail.sellerName != null && detail.sellerName!.isNotEmpty)
              Text(
                detail.sellerName!,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            if (detail.isOfficialSeller) ...[
              const SizedBox(width: AppSpacing.xs),
              _OfficialBadge(),
            ],
            RtiBadge(
              style: RtiBadgeStyle.summary,
              analysis: detail.analysisDisplay,
              color: detail.analysisDisplay.isV2 ? null : rtiColor,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          detail.name,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            height: 1.35,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _RatingRow(detail: detail),
        const SizedBox(height: AppSpacing.md),
        _PriceRow(detail: detail),
      ],
    );
  }
}

class _OfficialBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: 2,
        ),
        child: Text(
          AppLocalizations.of(context).detailOfficialSeller,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w800,
            fontSize: AppFontSize.labelSmall,
          ),
        ),
      ),
    );
  }
}

class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.detail});

  final ProductDetail detail;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (detail.avgRating != null)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 5; i++)
                Icon(
                  i < detail.avgRating!.floor()
                      ? Icons.star
                      : (i < detail.avgRating!
                            ? Icons.star_half
                            : Icons.star_border),
                  color: const Color(0xFFF59E0B),
                  size: 16,
                ),
              const SizedBox(width: AppSpacing.xxs),
              Text(
                detail.avgRating!.toStringAsFixed(1),
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ],
          ),
        if ((detail.reviewCount ?? 0) > 0)
          Text(
            AppLocalizations.of(
              context,
            ).detailFormattedReviewCount(formatSearchCount(detail.reviewCount)),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.detail});

  final ProductDetail detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          formatSearchPrice(detail.price),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        if (detail.deliveryInfo != null && detail.deliveryInfo!.isNotEmpty)
          Text(
            detail.deliveryInfo!,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

class ProductSpecChips extends StatelessWidget {
  const ProductSpecChips({super.key, required this.chips});

  final List<ProductSpecChip> chips;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: chips.map((chip) => _SpecChipItem(chip: chip)).toList(),
    );
  }
}

IconData _iconDataFor(String tag) => switch (tag) {
  'noise' => Icons.hearing_disabled_outlined,
  'bluetooth' => Icons.bluetooth,
  'water' => Icons.water_drop_outlined,
  'call' => Icons.call_outlined,
  'battery' => Icons.battery_charging_full_outlined,
  'earphone' => Icons.headset_outlined,
  'weight' => Icons.scale_outlined,
  _ => Icons.check_circle_outline,
};

class _SpecChipItem extends StatelessWidget {
  const _SpecChipItem({required this.chip});

  final ProductSpecChip chip;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.small,
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _iconDataFor(chip.iconData),
              size: 16,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  chip.label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.caption,
                  ),
                ),
                if (chip.subtitle.isNotEmpty)
                  Text(
                    chip.subtitle,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: AppFontSize.labelSmall,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
