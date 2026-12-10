import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/features/external_product/domain/entities/external_product_ref.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/features/category/domain/entities/product_category_master.dart';

// 서버 데이터로 채울 수 있는 메뉴만 둔다. 정렬 메뉴는 home_navigation.dart 참고.
const homeNavItems = ['홈', '베스트', '신상품', '리뷰랭킹', '반려동물'];

final banners = localizedHomeBanners(
  lookupAppLocalizations(const Locale('ko')),
);

List<HomeBannerData> localizedHomeBanners(AppLocalizations l10n) => [
  HomeBannerData(
    title: l10n.homeFallbackSummerTitle,
    emphasis: l10n.homeFallbackSummerEmphasis,
    description: l10n.homeFallbackSummerDescription,
    ctaLabel: l10n.homeFallbackCheckNow,
    badgeLabel: l10n.homeFallbackRtiPick,
    assetPath: 'assets/images/home/banners/banner_1.webp',
    color: Color(0xFFEAF4FF),
    accentColor: AppColors.primary,
    icon: Icons.air,
  ),
  HomeBannerData(
    title: l10n.homeFallbackFreshFoodTitle,
    emphasis: l10n.homeFallbackFreshFoodEmphasis,
    description: l10n.homeFallbackFreshFoodDescription,
    ctaLabel: l10n.homeFallbackViewDetails,
    badgeLabel: l10n.homeFallbackRtiStable,
    assetPath: 'assets/images/home/banners/banner_2.webp',
    color: Color(0xFFEAF6E6),
    accentColor: AppColors.success,
    icon: Icons.eco_outlined,
  ),
  HomeBannerData(
    title: l10n.homeFallbackBeautyTitle,
    emphasis: l10n.homeFallbackBeautyEmphasis,
    description: l10n.homeFallbackBeautyDescription,
    ctaLabel: l10n.homeFallbackBrowse,
    badgeLabel: l10n.homeFallbackRtiPick,
    assetPath: 'assets/images/home/banners/banner_3.webp',
    color: Color(0xFFFFF1F7),
    accentColor: AppColors.warning,
    icon: Icons.spa_outlined,
  ),
  HomeBannerData(
    title: l10n.homeFallbackPetTitle,
    emphasis: l10n.homeFallbackPetEmphasis,
    description: l10n.homeFallbackPetDescription,
    ctaLabel: l10n.homeFallbackLearnMore,
    badgeLabel: l10n.homeFallbackRtiPick,
    assetPath: 'assets/images/home/banners/banner_4.webp',
    color: AppColors.surfaceMuted,
    accentColor: AppColors.primaryDark,
    icon: Icons.pets_outlined,
  ),
  HomeBannerData(
    title: l10n.homeFallbackRiceCookerTitle,
    emphasis: l10n.homeFallbackRiceCookerEmphasis,
    description: l10n.homeFallbackRiceCookerDescription,
    ctaLabel: l10n.homeFallbackCheckNow,
    badgeLabel: 'RTI 94%',
    assetPath: 'assets/images/home/banners/banner_5.webp',
    color: Color(0xFFF5F0E8),
    accentColor: Color(0xFF8B5E3C),
    icon: Icons.kitchen_outlined,
  ),
  HomeBannerData(
    title: l10n.homeFallbackCoffeeTitle,
    emphasis: l10n.homeFallbackCoffeeEmphasis,
    description: l10n.homeFallbackCoffeeDescription,
    ctaLabel: l10n.homeFallbackCheckNow,
    badgeLabel: 'RTI 93%',
    assetPath: 'assets/images/home/banners/banner_6.webp',
    color: Color(0xFFFAF6F0),
    accentColor: Color(0xFF6B4226),
    icon: Icons.local_cafe_outlined,
  ),
  HomeBannerData(
    title: l10n.homeFallbackHumidifierTitle,
    emphasis: l10n.homeFallbackHumidifierEmphasis,
    description: l10n.homeFallbackHumidifierDescription,
    ctaLabel: l10n.homeFallbackCheckNow,
    badgeLabel: 'RTI 90%',
    assetPath: 'assets/images/home/banners/banner_7.webp',
    color: Color(0xFFF0F7F4),
    accentColor: Color(0xFF2D7A5A),
    icon: Icons.air_outlined,
  ),
  HomeBannerData(
    title: l10n.homeFallbackVacuumTitle,
    emphasis: l10n.homeFallbackVacuumEmphasis,
    description: l10n.homeFallbackVacuumDescription,
    ctaLabel: l10n.homeFallbackCheckNow,
    badgeLabel: 'RTI 91%',
    assetPath: 'assets/images/home/banners/banner_8.webp',
    color: Color(0xFFF2F6F2),
    accentColor: Color(0xFF3D6B45),
    icon: Icons.cleaning_services_outlined,
  ),
];

const quickCategories = [
  QuickCategoryData(
    label: '리뷰랭킹',
    iconAssetPath:
        'assets/images/home/icons/icon-review-ranking-transparent.png',
  ),
  QuickCategoryData(
    label: '뷰티',
    iconAssetPath: 'assets/images/home/icons/icon-beauty-transparent.png',
  ),
  QuickCategoryData(
    label: '가전',
    iconAssetPath: 'assets/images/home/icons/icon-appliance-transparent.png',
  ),
  QuickCategoryData(
    label: '인테리어',
    iconAssetPath: 'assets/images/home/icons/icon-interior-transparent.png',
  ),
  QuickCategoryData(
    label: '푸드',
    iconAssetPath: 'assets/images/home/icons/icon-food-transparent.png',
  ),
  QuickCategoryData(
    label: '스포츠',
    iconAssetPath: 'assets/images/home/icons/icon-sports-transparent.png',
  ),
  QuickCategoryData(
    label: '전체보기',
    iconAssetPath:
        'assets/images/home/icons/icon-all-categories-transparent.png',
  ),
];

const trendingKeywords = <String>[];

const recommendedProducts = <HomeProductData>[];

final popularCategories = [
  for (final category in productCategoryTree)
    PopularCategoryData(
      label: category.label,
      icon: _popularCategoryIcons[category.id] ?? Icons.category_outlined,
    ),
];

const _popularCategoryIcons = {
  'digital-appliance': Icons.devices_other_outlined,
  'fashion-clothing': Icons.checkroom_outlined,
  'fashion-accessory': Icons.shopping_bag_outlined,
  'beauty': Icons.spa_outlined,
  'food': Icons.restaurant_outlined,
  'living-kitchen': Icons.kitchen_outlined,
  'furniture-interior': Icons.chair_outlined,
  'sports-leisure': Icons.sports_soccer_outlined,
  'car-tools': Icons.directions_car_outlined,
  'baby-kids': Icons.child_care_outlined,
  'pet': Icons.pets_outlined,
  'book-stationery-hobby': Icons.menu_book_outlined,
  'travel-service': Icons.luggage_outlined,
  'luxury-brand': Icons.diamond_outlined,
};

List<BenefitData> localizedHomeBenefits(AppLocalizations l10n) => [
  BenefitData(title: '10%', description: l10n.homeBenefitWelcomeCoupon),
  BenefitData(
    title: l10n.homeBenefitFree,
    description: l10n.homeBenefitShippingCoupon,
  ),
  BenefitData(title: '3,000P', description: l10n.homeBenefitRewardPoints),
];

class HomeBannerData {
  const HomeBannerData({
    required this.title,
    required this.emphasis,
    required this.description,
    required this.ctaLabel,
    required this.badgeLabel,
    this.assetPath,
    this.imageUrl,
    this.mobileImageUrl,
    this.targetUrl,
    required this.color,
    required this.accentColor,
    required this.icon,
  });

  final String title;
  final String emphasis;
  final String description;
  final String ctaLabel;
  final String badgeLabel;
  final String? assetPath;
  final String? imageUrl;
  final String? mobileImageUrl;
  final String? targetUrl;
  final Color color;
  final Color accentColor;
  final IconData icon;
}

class QuickCategoryData {
  const QuickCategoryData({required this.label, required this.iconAssetPath});

  final String label;
  final String iconAssetPath;
}

class HomeProductData {
  const HomeProductData({
    this.detailPath,
    this.chatProductId,
    this.routeContext,
    required this.productId,
    required this.name,
    required this.storeName,
    required this.priceLabel,
    required this.ratingLabel,
    required this.reviewCountLabel,
    required this.rtiLabel,
    this.attentionReviewLabel,
    this.analysisDescription,
    required this.imageUrl,
    required this.label,
  });

  final String? detailPath;
  final String? chatProductId;
  final ProductRouteContext? routeContext;
  final String productId;
  final String name;
  final String storeName;
  final String priceLabel;
  final String ratingLabel;
  final String reviewCountLabel;
  final String rtiLabel;
  final String? attentionReviewLabel;
  final String? analysisDescription;
  final String imageUrl;
  final String label;
}

class PopularCategoryData {
  const PopularCategoryData({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class BenefitData {
  const BenefitData({required this.title, required this.description});

  final String title;
  final String description;
}
