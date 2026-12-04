import 'package:re_view_front/shared/widgets/loading_view.dart';
import 'package:re_view_front/shared/widgets/list_row_skeleton.dart';
import 'package:re_view_front/core/analysis/analysis_display.dart';
import 'package:re_view_front/shared/widgets/product_card_layout.dart';
import 'package:re_view_front/shared/widgets/product_review_metrics.dart';
import 'package:re_view_front/shared/widgets/product_card_skeleton.dart';
// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/features/settings/presentation/providers/settings_providers.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_item.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/app_network_image.dart';
import 'package:re_view_front/features/my_page/presentation/widgets/my_page/my_page_common.dart';

class MyPageSavedProductsSection extends StatelessWidget {
  const MyPageSavedProductsSection({
    required this.items,
    required this.isLoading,
    required this.onProductTap,
  });

  final List<WishlistItem> items;
  final bool isLoading;
  final ValueChanged<WishlistItem> onProductTap;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      if (items.isEmpty) {
        return LoadingSkeleton(
          child: LayoutBuilder(
            builder: (context, constraints) => ProductCardRows(
              columns: _savedProductColumns(constraints.maxWidth),
              spacing: AppSpacing.md,
              itemCount: 4,
              itemBuilder: (context, _) =>
                  const ProductCardSkeleton(borderRadius: AppRadius.small),
            ),
          ),
        );
      }
      return SizedBox(
        height: 180,
        child: AppLoadingView(
          message: AppLocalizations.of(context).myPageWishlistLoading,
        ),
      );
    }

    if (items.isEmpty) {
      return MyPageEmptyPanel(
        icon: Icons.favorite_border,
        message: AppLocalizations.of(context).myPageWishlistEmpty,
      );
    }

    final displayItems = items.take(4).toList(growable: false);
    return LayoutBuilder(
      builder: (context, constraints) {
        return ProductCardRows(
          columns: _savedProductColumns(constraints.maxWidth),
          spacing: AppSpacing.md,
          itemCount: displayItems.length,
          itemBuilder: (context, index) => _card(context, displayItems[index]),
        );
      },
    );
  }

  Widget _card(BuildContext context, WishlistItem item) {
    return MyPageCompactProductCard(
      key: ValueKey(item.productId),
      stacked: true,
      title: item.name,
      subtitle:
          item.platform ??
          item.categoryDisplayName ??
          AppLocalizations.of(context).externalUnanalyzed,
      imageUrl: item.imageUrl,
      price: item.price,
      rating: item.avgRating,
      reviewCount: item.reviewCount,
      analysis: item.analysisDisplay,
      analyzedReviewCount: item.summary?.catalogAnalysis?.reviewCount,
      onTap: () => onProductTap(item),
    );
  }
}

int _savedProductColumns(double width) => switch (width) {
  >= 1000 => 4,
  >= 600 => 2,
  _ => 1,
};

class MyPageCompactProductCard extends ConsumerWidget {
  const MyPageCompactProductCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.analysis,
    required this.onTap,
    this.analyzedReviewCount,
    this.gradeLabel,
    this.stacked = false,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final int? price;
  final double? rating;
  final int? reviewCount;
  final AnalysisDisplay analysis;
  final int? analyzedReviewCount;
  final String? gradeLabel;
  final VoidCallback onTap;
  final bool stacked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rtiLabelStyle = ref.watch(
      confirmedDisplayPreferencesProvider.select(
        (value) => value?.rtiLabelStyle,
      ),
    );
    final details = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          price == null
              ? AppLocalizations.of(context).homePriceUnavailable
              : myPageFormatPrice(context, price!),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        if (gradeLabel case final String grade)
          Text(
            grade,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ProductReviewMetrics(
          rating: rating,
          reviewCount: reviewCount,
          analysis: analysis,
          showRti: rtiLabelStyle != 'NONE',
          largeRti: rtiLabelStyle == 'BADGE_LARGE',
          analyzedReviewCount: analyzedReviewCount,
          alignment: stacked ? WrapAlignment.spaceBetween : WrapAlignment.start,
        ),
      ],
    );

    return MyPagePanel(
      onTap: onTap,
      padding: stacked ? EdgeInsets.zero : const EdgeInsets.all(AppSpacing.md),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: productCardImageAspectRatio,
                  child: AppNetworkImage(
                    url: imageUrl,
                    thumbnailWidth: 480,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppRadius.sm),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: details,
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox.square(
                  dimension: 96,
                  child: AppNetworkImage(
                    url: imageUrl,
                    thumbnailWidth: 240,
                    borderRadius: AppRadius.small,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: details),
              ],
            ),
    );
  }
}
