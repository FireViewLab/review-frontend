import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/product_review_metrics.dart';
import 'package:re_view_front/app/theme/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/features/settings/presentation/providers/settings_providers.dart';
import 'package:re_view_front/shared/widgets/product_card_layout.dart';
import 'package:go_router/go_router.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/search/domain/entities/search_result_product.dart';
import 'package:re_view_front/shared/presentation/product_formatters.dart';
import 'package:re_view_front/shared/widgets/app_network_image.dart';
import 'package:re_view_front/features/search/presentation/widgets/search_product_actions.dart';

class SearchProductCard extends ConsumerStatefulWidget {
  const SearchProductCard({super.key, required this.product});

  final SearchResultProduct product;

  @override
  ConsumerState<SearchProductCard> createState() => _SearchProductCardState();
}

class _SearchProductCardState extends ConsumerState<SearchProductCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final preferences = ref.watch(confirmedDisplayPreferencesProvider);
    final compact = preferences?.cardDensity == 'COMPACT';
    final spacing = compact ? AppSpacing.xxs : AppSpacing.xs;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: AppMotion.of(context, AppMotion.fast),
        curve: AppMotion.enter,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hovered ? AppColors.primary : AppColors.border,
            width: _hovered ? 1.2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? const Color(0x302563EB)
                  : AppColors.shadowLowest,
              blurRadius: _hovered ? 24 : 8,
              spreadRadius: _hovered ? 1 : 0,
              offset: Offset(0, _hovered ? 10 : 4),
            ),
          ],
        ),
        transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => openSearchProductDetail(context, product),
            borderRadius: BorderRadius.circular(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  child: Align(
                    heightFactor: 1,
                    child: AspectRatio(
                      aspectRatio: productCardImageAspectRatio,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AnimatedScale(
                            scale:
                                _hovered &&
                                    !MediaQuery.disableAnimationsOf(context)
                                ? 1.035
                                : 1,
                            duration: AppMotion.of(context, AppMotion.fast),
                            curve: AppMotion.enter,
                            child: AppNetworkImage(
                              url: product.imageUrl,
                              thumbnailWidth: 480,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(9),
                              ),
                            ),
                          ),
                          Positioned.fill(
                            child: SearchProductHoverTapLayer(
                              onEnter: () => setState(() => _hovered = true),
                              onExit: () => setState(() => _hovered = false),
                              onTap: () =>
                                  openSearchProductDetail(context, product),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(spacing),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // RTI 배지는 이미지 위에 겹치지 않고 정보 영역에 둔다.
                      if (product.platform case final String platform)
                        Text(
                          platform,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w800,
                                fontSize: AppFontSize.labelSmall,
                              ),
                        ),
                      if (product.subCategory?.isNotEmpty ?? false)
                        Text(
                          product.subCategory!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      const SizedBox(height: 2),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 13,
                                    height: 1.22,
                                  ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          SearchProductQuickActions(productId: product.id),
                        ],
                      ),
                      SizedBox(height: spacing),
                      ProductReviewMetrics(
                        rating: product.avgRating,
                        reviewCount: product.reviewCount,
                        analysis: product.analysisDisplay,
                        showRti: preferences?.rtiLabelStyle != 'NONE',
                        largeRti: preferences?.rtiLabelStyle == 'BADGE_LARGE',
                        analyzedReviewCount:
                            product.summary?.catalogAnalysis?.reviewCount,
                      ),
                      SizedBox(height: spacing),
                      Text(
                        localizedSearchPrice(
                          AppLocalizations.of(context),
                          product.price,
                        ),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w900,
                              fontSize: 17,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SearchProductHoverTapLayer extends StatelessWidget {
  const SearchProductHoverTapLayer({
    super.key,
    required this.onEnter,
    required this.onExit,
    required this.onTap,
  });

  final VoidCallback onEnter;
  final VoidCallback onExit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => onEnter(),
      onExit: (_) => onExit(),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: const ColoredBox(color: Colors.transparent),
      ),
    );
  }
}

void openSearchProductDetail(
  BuildContext context,
  SearchResultProduct product,
) {
  context.go(product.detailPath, extra: product.routeContext);
}
