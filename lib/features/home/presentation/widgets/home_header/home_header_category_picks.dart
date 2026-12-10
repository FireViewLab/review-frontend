// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/category/domain/entities/product_category_master.dart';
import 'package:re_view_front/features/category/domain/entities/product_category_resolver.dart';
import 'package:re_view_front/features/home/presentation/data/home_content.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/presentation/product_formatters.dart';
import 'package:re_view_front/shared/widgets/app_network_image.dart';
import 'package:re_view_front/features/home/presentation/widgets/home_header/home_header_category_assets.dart';

class HomeHeaderPopularCategoryAndPickPreview extends StatelessWidget {
  const HomeHeaderPopularCategoryAndPickPreview({
    required this.products,
    required this.onCategorySelected,
  });

  final List<HomeProductData> products;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final categories = productCategoryTree.take(5).toList(growable: false);
    final picks = _pickItems(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).homePopularCategoriesNow,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            for (final category in categories)
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => onCategorySelected(category.label),
                  child: Column(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceMuted,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: HomeHeaderCategoryAssetImage(
                          assetPath: homeHeaderCategoryAssetPath(category.id),
                          width: 46,
                          height: 46,
                          scale: 1.25,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        category.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Row(
          children: [
            Text(
              AppLocalizations.of(context).homeCategoryPickTitle,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            const Icon(
              Icons.chevron_right,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 150,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final item in picks) ...[
                Expanded(
                  child: HomeHeaderCategoryPickCard(
                    item: item,
                    onTap: () => onCategorySelected(item.searchLabel),
                  ),
                ),
                if (item != picks.last) const SizedBox(width: AppSpacing.xs),
              ],
            ],
          ),
        ),
      ],
    );
  }

  List<HomeHeaderCategoryPickItem> _pickItems(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (products.isNotEmpty) {
      return [
        for (final product in products.take(4))
          HomeHeaderCategoryPickItem.product(
            product,
            fallbackLabel: l10n.homeCategoryRecommendedLabel,
          ),
      ];
    }

    return [
      HomeHeaderCategoryPickItem.fallback(
        title: l10n.homeFallbackPickAirPods,
        searchLabel: '애플 에어팟 프로 2세대',
        categoryLabel: l10n.homeFallbackCategoryElectronics,
        assetPath:
            'assets/images/categories/category_images/68_digital_video_audio_earphones.webp',
        priceLabel: localizedSearchPrice(l10n, 359000),
        ratingLabel: '4.8',
        rtiLabel: 'RTI 91',
      ),
      HomeHeaderCategoryPickItem.fallback(
        title: l10n.homeFallbackPickToner,
        searchLabel: '딥티 미스트 토너',
        categoryLabel: l10n.homeQuickBeauty,
        assetPath:
            'assets/images/categories/category_images/54_beauty_makeup_lipstick_blush.webp',
        priceLabel: localizedSearchPrice(l10n, 28000),
        ratingLabel: '4.9',
        rtiLabel: 'RTI 89',
      ),
      HomeHeaderCategoryPickItem.fallback(
        title: l10n.homeFallbackPickTuna,
        searchLabel: '동원참치 150g 10캔',
        categoryLabel: l10n.homeFallbackCategoryGroceries,
        assetPath:
            'assets/images/categories/category_images/69_food_processed_ramen.webp',
        priceLabel: localizedSearchPrice(l10n, 28000),
        ratingLabel: '4.7',
        rtiLabel: 'RTI 90',
      ),
      HomeHeaderCategoryPickItem.fallback(
        title: l10n.homeFallbackPickVacuum,
        searchLabel: '다이슨 V15 청소기',
        categoryLabel: l10n.homeFallbackCategoryHomeKitchen,
        assetPath:
            'assets/images/categories/category_images/44_digital_life_appliance_air_purifier.webp',
        priceLabel: localizedSearchPrice(l10n, 159000),
        ratingLabel: '4.6',
        rtiLabel: 'RTI 92',
      ),
    ];
  }
}

class HomeHeaderCategoryPickCard extends StatelessWidget {
  const HomeHeaderCategoryPickCard({required this.item, required this.onTap});

  final HomeHeaderCategoryPickItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.categoryLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                  fontSize: AppFontSize.labelSmall,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Expanded(
                child: ClipRRect(
                  borderRadius: AppRadius.small,
                  child: Center(
                    child: item.usesNetworkImage
                        ? AppNetworkImage(
                            url: item.imageUrl,
                            thumbnailWidth: 240,
                            fit: BoxFit.contain,
                            placeholderIcon: Icons.inventory_2_outlined,
                            iconSize: 26,
                          )
                        : HomeHeaderCategoryAssetImage(
                            assetPath: item.imageUrl,
                            scale: 1.25,
                          ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: AppFontSize.labelSmall,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.star, color: AppColors.ratingStar, size: 12),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Text(
                      item.ratingLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                        fontSize: AppFontSize.labelSmall,
                      ),
                    ),
                  ),
                  Text(
                    item.rtiLabel,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
                      fontSize: AppFontSize.labelSmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeHeaderCategoryPickItem {
  const HomeHeaderCategoryPickItem({
    required this.title,
    required this.categoryLabel,
    required this.imageUrl,
    required this.priceLabel,
    required this.ratingLabel,
    required this.rtiLabel,
    required this.searchLabel,
  });

  factory HomeHeaderCategoryPickItem.product(
    HomeProductData product, {
    required String fallbackLabel,
  }) {
    return HomeHeaderCategoryPickItem(
      title: product.name,
      categoryLabel: product.label.isEmpty ? fallbackLabel : product.label,
      imageUrl: product.imageUrl.isEmpty
          ? _fallbackAssetPathForProduct(product)
          : product.imageUrl,
      priceLabel: product.priceLabel,
      ratingLabel: product.ratingLabel,
      rtiLabel: product.rtiLabel,
      searchLabel: product.name,
    );
  }

  const factory HomeHeaderCategoryPickItem.fallback({
    required String title,
    required String searchLabel,
    required String categoryLabel,
    required String assetPath,
    required String priceLabel,
    required String ratingLabel,
    required String rtiLabel,
  }) = HomeHeaderFallbackCategoryPickItem;

  final String title;
  final String categoryLabel;
  final String imageUrl;
  final String priceLabel;
  final String ratingLabel;
  final String rtiLabel;
  final String searchLabel;

  bool get usesNetworkImage =>
      imageUrl.startsWith('http://') || imageUrl.startsWith('https://');
}

class HomeHeaderFallbackCategoryPickItem extends HomeHeaderCategoryPickItem {
  const HomeHeaderFallbackCategoryPickItem({
    required super.title,
    required super.searchLabel,
    required super.categoryLabel,
    required String assetPath,
    required super.priceLabel,
    required super.ratingLabel,
    required super.rtiLabel,
  }) : super(imageUrl: assetPath);
}

String _fallbackAssetPathForProduct(HomeProductData product) {
  final resolved = resolveProductCategory(
    product.label,
    displayName: product.label,
    productName: product.name,
  );
  return homeHeaderCategoryAssetPath(resolved?.id ?? '') ??
      'assets/images/categories/category_images/58_digital_mobile_tablet_camera.webp';
}
