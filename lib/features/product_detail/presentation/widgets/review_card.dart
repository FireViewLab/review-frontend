import 'package:re_view_front/shared/widgets/rti_badge.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/presentation/analysis_formatters.dart';
import 'package:re_view_front/shared/presentation/review_evidence_formatter.dart';
import 'package:re_view_front/shared/widgets/review_photo_view.dart';
import 'package:re_view_front/features/settings/domain/entities/settings_data.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_review.dart';
import 'package:re_view_front/features/product_detail/presentation/widgets/review_rti_analysis_dialog.dart';
import 'package:re_view_front/shared/presentation/product_formatters.dart';
import 'package:re_view_front/shared/widgets/image_preview_dialog.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
    this.safeCount = 0,
    this.warnCount = 0,
    this.dangerCount = 0,
    this.onFeedback,
    this.productId,
    this.productName = '',
    this.preferences,
  });

  final SettingsData? preferences;
  final ProductReview review;
  final int safeCount;
  final int warnCount;
  final int dangerCount;
  final Future<bool> Function(String feedbackType)? onFeedback;
  final int? productId;
  final String productName;

  @override
  Widget build(BuildContext context) {
    final images = validReviewImages(review.imageUrls);
    final rtiColor = (review.analysisDisplay.isV2
        ? review.analysisDisplay.color
        : colorFromHex(review.rtiColor));

    final risky =
        !review.analysisDisplay.isV2 &&
        review.rtiScore != null &&
        review.rtiScore! < (preferences?.rtiThreshold ?? 0);
    return GestureDetector(
      onTap:
          preferences?.autoOpenAnalysisPopup == true &&
              risky &&
              review.rtiDetail != null
          ? () => showReviewRtiAnalysisDialog(
              context,
              review,
              safeCount: safeCount,
              warnCount: warnCount,
              dangerCount: dangerCount,
              productId: productId,
              productName: productName,
            )
          : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.medium,
          border: Border.all(color: AppColors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ReviewHeader(
                review: review,
                analysisBadge: preferences?.rtiLabelStyle == 'NONE'
                    ? null
                    : RtiBadge(
                        style: RtiBadgeStyle.review,
                        analysis: review.analysisDisplay,
                        legacyGrade: review.rtiLabel,
                        color: rtiColor,
                        large: preferences?.rtiLabelStyle == 'BADGE_LARGE',
                        showChevron: review.rtiDetail != null,
                        onTap: () => showReviewRtiAnalysisDialog(
                          context,
                          review,
                          safeCount: safeCount,
                          warnCount: warnCount,
                          dangerCount: dangerCount,
                          productId: productId,
                          productName: productName,
                        ),
                      ),
                menu: PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert,
                    size: 18,
                    color: AppColors.textTertiary,
                  ),
                  padding: EdgeInsets.zero,
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'ANALYSIS',
                      child: Text(
                        AppLocalizations.of(context).detailViewReviewAnalysis,
                      ),
                    ),
                    PopupMenuItem(
                      value: 'HELPFUL',
                      child: Text(AppLocalizations.of(context).detailHelpful),
                    ),
                    PopupMenuItem(
                      value: 'NOT_HELPFUL',
                      child: Text(
                        AppLocalizations.of(context).detailNotHelpful,
                      ),
                    ),
                  ],
                  onSelected: (value) async {
                    if (value == 'ANALYSIS') {
                      showReviewRtiAnalysisDialog(
                        context,
                        review,
                        safeCount: safeCount,
                        warnCount: warnCount,
                        dangerCount: dangerCount,
                        productId: productId,
                        productName: productName,
                      );
                      return;
                    }
                    if (onFeedback == null) return;
                    final success = await onFeedback!(value);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            success
                                ? AppLocalizations.of(
                                    context,
                                  ).detailFeedbackSubmitted
                                : AppLocalizations.of(
                                    context,
                                  ).detailFeedbackFailed,
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                review.content,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textPrimary,
                  height: 1.6,
                ),
              ),
              if (review.analysisDisplay.localizedReasons(context).isNotEmpty &&
                  preferences?.showSuspiciousLabel != false) ...[
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: ReviewEvidenceFormatter.list(
                    context,
                    review.analysisDisplay.localizedReasons(context),
                  ).map((r) => _ReasonChip(label: r, color: rtiColor)).toList(),
                ),
              ],
              if (images.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 80,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: images.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: AppSpacing.xs),
                    itemBuilder: (context, index) => ImagePreviewThumbnail(
                      imageUrls: images,
                      index: index,
                      size: 80,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewHeader extends StatelessWidget {
  const _ReviewHeader({
    required this.review,
    required this.analysisBadge,
    required this.menu,
  });

  final ProductReview review;
  final Widget? analysisBadge;
  final Widget menu;

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.labelSmall;
    final author = Text(
      review.authorName,
      style: labelStyle?.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w800,
      ),
    );
    final ratingAndMetadata = Wrap(
      spacing: AppSpacing.xs,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 5; i++)
              Icon(
                i < review.rating ? Icons.star : Icons.star_border,
                color: const Color(0xFFF59E0B),
                size: 13,
              ),
          ],
        ),
        Text(
          review.platform.isEmpty
              ? review.createdAt
              : '${review.createdAt} · ${review.platform}',
          style: labelStyle?.copyWith(
            color: AppColors.textSecondary,
            fontSize: AppFontSize.labelSmall,
          ),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        const labelSize = 11.0;
        final textScale =
            MediaQuery.textScalerOf(context).scale(labelSize) / labelSize;
        final narrow =
            constraints.maxWidth < 420 * textScale.clamp(1, double.infinity);
        final authorAndBadge = [
          author,
          if (review.isVerifiedPurchase) _VerifiedBadge(),
        ];
        final identity = narrow
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: authorAndBadge,
              )
            : Wrap(
                spacing: AppSpacing.xxs,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: authorAndBadge,
              );
        final titleAndActions = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: narrow
                  ? identity
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: [identity, ratingAndMetadata],
                    ),
            ),
            if (analysisBadge != null) ...[
              const SizedBox(width: AppSpacing.xs),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: constraints.maxWidth * .4,
                ),
                child: analysisBadge!,
              ),
              const SizedBox(width: AppSpacing.xxs),
            ],
            menu,
          ],
        );
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Avatar(name: review.authorName),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: narrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: [titleAndActions, ratingAndMetadata],
                    )
                  : titleAndActions,
            ),
          ],
        );
      },
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: AppColors.primaryLight,
      child: Text(
        name.isNotEmpty ? name[0] : '?',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _VerifiedBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
        child: Text(
          AppLocalizations.of(context).detailVerified,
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

class _ReasonChip extends StatelessWidget {
  const _ReasonChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
            fontSize: AppFontSize.labelSmall,
          ),
        ),
      ),
    );
  }
}
