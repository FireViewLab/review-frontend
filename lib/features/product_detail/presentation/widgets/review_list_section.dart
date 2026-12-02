import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/presentation/analysis_formatters.dart';
import 'package:re_view_front/core/analysis/analysis_display.dart';
import 'package:re_view_front/shared/presentation/review_evidence_formatter.dart';
import 'package:re_view_front/shared/widgets/review_photo_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/features/settings/domain/entities/settings_data.dart';
import 'package:re_view_front/features/settings/presentation/providers/settings_providers.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_review.dart';
import 'package:re_view_front/features/product_detail/presentation/widgets/review_rti_analysis_dialog.dart';
import 'package:re_view_front/shared/presentation/product_formatters.dart';
import 'package:re_view_front/shared/widgets/image_preview_dialog.dart';

enum ReviewSortOption { newest, verified, withPhoto, rtiHigh, helpful }

class ReviewListSection extends ConsumerStatefulWidget {
  const ReviewListSection({
    super.key,
    required this.reviews,
    this.safeCount = 0,
    this.warnCount = 0,
    this.dangerCount = 0,
    this.onFeedback,
    this.productId,
    this.productName = '',
  });

  final List<ProductReview> reviews;
  final int safeCount;
  final int warnCount;
  final int dangerCount;
  final Future<bool> Function(int reviewId, String feedbackType)? onFeedback;
  final int? productId;
  final String productName;

  @override
  ConsumerState<ReviewListSection> createState() => _ReviewListSectionState();
}

class _ReviewListSectionState extends ConsumerState<ReviewListSection> {
  /// 처음에 그리는 리뷰 수. 리뷰가 많아도 첫 화면을 빨리 그리기 위해 나눠서 보여 준다.
  static const _pageSize = 10;

  ReviewSortOption? _selectedSort;
  bool _showHidden = false;
  SettingsData? _preferences;
  List<ProductReview>? _cachedSource;
  Object? _cachedOptions;
  List<ProductReview> _cachedReviews = const [];
  int _hiddenCount = 0, _photoReviewCount = 0, _attentionReviewCount = 0;
  ReviewSortOption get _sortOption =>
      _selectedSort ??
      (_preferences?.reviewSortOrder == 'HELPFUL'
          ? ReviewSortOption.helpful
          : ReviewSortOption.newest);
  bool _isHidden(ProductReview review) {
    final settings = _preferences;
    return !_showHidden &&
        settings?.hideRiskyReviews == true &&
        review.rtiScore != null &&
        review.rtiScore! < settings!.rtiThreshold;
  }

  // The last list filter stays independent of the gallery view.
  bool _photoOnly = false;
  bool _photoView = false;
  bool _attentionOnly = false;
  int _visibleCount = _pageSize;

  List<ProductReview> get _filteredSortedReviews {
    final settings = _preferences;
    final options = (
      _selectedSort,
      _showHidden,
      _photoOnly || _photoView,
      _attentionOnly,
      settings?.hideRiskyReviews,
      settings?.rtiThreshold,
      settings?.prioritizeVerifiedReviews,
      settings?.reviewSortOrder,
    );
    if (identical(_cachedSource, widget.reviews) && _cachedOptions == options) {
      return _cachedReviews;
    }
    _cachedSource = widget.reviews;
    _cachedOptions = options;
    final hasPhotos = {
      for (final r in widget.reviews)
        r: validReviewImages(r.imageUrls).isNotEmpty,
    };
    _photoReviewCount = hasPhotos.values.where((v) => v).length;
    _hiddenCount = widget.reviews.where(_isHidden).length;
    final availableReviews = widget.reviews
        .where((r) => !_isHidden(r))
        .toList();
    final attentionReviews = availableReviews
        .where((r) => r.analysisDisplay.isAttentionReview)
        .toList();
    _attentionReviewCount = attentionReviews.length;
    var list = _attentionOnly ? attentionReviews : availableReviews;
    final dates = {
      for (final r in list)
        r: DateTime.tryParse(r.createdAt.replaceAll('.', '-')),
    };
    list.sort((a, b) {
      final first = dates[a];
      final second = dates[b];
      if (first == null) return second == null ? 0 : 1;
      if (second == null) return -1;
      return second.compareTo(first);
    });
    if (_selectedSort == null &&
        (_preferences?.prioritizeVerifiedReviews == true ||
            _preferences?.reviewSortOrder == 'VERIFIED_RECENT')) {
      list = [
        for (final r in list)
          if (r.isVerifiedPurchase) r,
        for (final r in list)
          if (!r.isVerifiedPurchase) r,
      ];
    }

    if (_photoOnly || _photoView) {
      list = list.where((r) => hasPhotos[r] == true).toList();
    }

    return _cachedReviews = switch (_sortOption) {
      ReviewSortOption.newest => list,
      ReviewSortOption.verified =>
        list.where((r) => r.isVerifiedPurchase).toList(),
      ReviewSortOption.withPhoto =>
        list.where((r) => hasPhotos[r] == true).toList(),
      ReviewSortOption.helpful =>
        (list..sort((a, b) {
          if (a.helpfulCount == null) return b.helpfulCount == null ? 0 : 1;
          if (b.helpfulCount == null) return -1;
          return b.helpfulCount!.compareTo(a.helpfulCount!);
        })),
      ReviewSortOption.rtiHigh =>
        (list..sort((a, b) {
          if (a.analysisDisplay.score == null) {
            return b.analysisDisplay.score == null ? 0 : 1;
          }
          if (b.analysisDisplay.score == null) return -1;
          return b.analysisDisplay.score!.compareTo(a.analysisDisplay.score!);
        })),
    };
  }

  @override
  Widget build(BuildContext context) {
    _preferences = ref.watch(confirmedDisplayPreferencesProvider);
    final preferences = _preferences;
    final reviews = _filteredSortedReviews;
    final hiddenCount = _hiddenCount;
    final preferencesState = ref.watch(savedDisplayPreferencesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (preferencesState.hasError)
          TextButton.icon(
            onPressed: () => ref.invalidate(savedDisplayPreferencesProvider),
            icon: const Icon(Icons.refresh),
            label: Text(AppLocalizations.of(context).detailSettingsRetry),
          ),
        if (hiddenCount > 0)
          TextButton(
            onPressed: () => setState(() {
              _showHidden = true;
            }),
            child: Text(
              AppLocalizations.of(context).detailShowHiddenReviews(hiddenCount),
            ),
          ),
        if (_sortOption == ReviewSortOption.helpful &&
            !widget.reviews.any((r) => r.helpfulCount != null))
          Text(AppLocalizations.of(context).detailHelpfulUnavailable),
        ReviewPhotoToolbar(
          photoOnly: _photoOnly,
          photoView: _photoView,
          attentionOnly: _attentionOnly,
          loadedCount: widget.reviews.length,
          photoReviewCount: _photoReviewCount,
          attentionReviewCount: _attentionReviewCount,
          onPhotoOnlyChanged: (v) => setState(() => _photoOnly = v),
          onPhotoViewChanged: (v) => setState(() => _photoView = v),
          onAttentionOnlyChanged: (v) => setState(() {
            _attentionOnly = v;
            _visibleCount = _pageSize;
          }),
          sortControls: _FilterRow(
            sortOption: _sortOption,
            onSortChanged: (v) => setState(() {
              _selectedSort = v;
              _visibleCount = _pageSize;
            }),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (widget.reviews.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.rate_review_outlined,
                    size: 40,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    AppLocalizations.of(context).detailNoReviews,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          )
        else if (reviews.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Center(
              child: Text(
                AppLocalizations.of(context).detailNoMatchingReviews,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ),
          )
        else ...[
          if (_photoView)
            ReviewPhotoGrid(
              entries: [
                for (final review in reviews.take(_visibleCount))
                  ReviewPhotoEntry(
                    reviewKey: review.id.toString(),
                    label: review.authorName,
                    images: review.imageUrls,
                  ),
              ],
            )
          else
            ...reviews
                .take(_visibleCount)
                .map(
                  (review) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: ReviewCard(
                      review: review,
                      preferences: preferences,
                      safeCount: widget.safeCount,
                      warnCount: widget.warnCount,
                      dangerCount: widget.dangerCount,
                      onFeedback: widget.onFeedback != null
                          ? (feedbackType) =>
                                widget.onFeedback!(review.id, feedbackType)
                          : null,
                      productId: widget.productId,
                      productName: widget.productName,
                    ),
                  ),
                ),
          if (reviews.length > _visibleCount)
            Center(
              child: OutlinedButton(
                onPressed: () => setState(() => _visibleCount += _pageSize),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.borderStrong),
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.small),
                  foregroundColor: AppColors.textPrimary,
                ),
                child: Text(
                  AppLocalizations.of(
                    context,
                  ).detailMoreReviewsRemaining(reviews.length - _visibleCount),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.sortOption, required this.onSortChanged});

  final ReviewSortOption sortOption;
  final ValueChanged<ReviewSortOption> onSortChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _FilterChip(
          label: AppLocalizations.of(context).settingsSortRecent,
          selected: sortOption == ReviewSortOption.newest,
          onTap: () => onSortChanged(ReviewSortOption.newest),
        ),
        _FilterChip(
          label: AppLocalizations.of(context).detailVerified,
          selected: sortOption == ReviewSortOption.verified,
          onTap: () => onSortChanged(ReviewSortOption.verified),
        ),
        _FilterChip(
          label: AppLocalizations.of(context).settingsSortHelpful,
          selected: sortOption == ReviewSortOption.helpful,
          onTap: () => onSortChanged(ReviewSortOption.helpful),
        ),
        _FilterChip(
          label: AppLocalizations.of(context).detailSortRti,
          selected: sortOption == ReviewSortOption.rtiHigh,
          onTap: () => onSortChanged(ReviewSortOption.rtiHigh),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      onSelected: (_) => onTap(),
    );
  }
}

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
                    : GestureDetector(
                        onTap: () => showReviewRtiAnalysisDialog(
                          context,
                          review,
                          safeCount: safeCount,
                          warnCount: warnCount,
                          dangerCount: dangerCount,
                          productId: productId,
                          productName: productName,
                        ),
                        child: _RtiBadgeSmall(
                          analysis: review.analysisDisplay,
                          score: review.analysisDisplay.score?.round(),
                          label: review.analysisDisplay.isV2
                              ? review.analysisDisplay.gradeLabel(context)
                              : review.rtiLabel,
                          color: rtiColor,
                          hasDetail: review.rtiDetail != null,
                          large: preferences?.rtiLabelStyle == 'BADGE_LARGE',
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
            fontSize: 11,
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
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}

class _RtiBadgeSmall extends StatelessWidget {
  const _RtiBadgeSmall({
    this.analysis,
    required this.score,
    required this.label,
    required this.color,
    this.hasDetail = false,
    this.large = false,
  });

  final AnalysisDisplay? analysis;
  final int? score;
  final String? label;
  final Color color;
  final bool hasDetail;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_user_outlined, size: 11, color: color),
          const SizedBox(width: 3),
          Flexible(
            child: Wrap(
              spacing: 4,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  analysis?.isV2 == true
                      ? analysis!.badgeText(context)
                      : (score != null
                            ? 'RTI $score'
                            : AppLocalizations.of(context).externalUnanalyzed),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: large ? 14 : 11,
                  ),
                ),
                if (score != null && label?.isNotEmpty == true)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 1,
                        height: 9,
                        color: color.withValues(alpha: 0.3),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          label!,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: color,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (hasDetail) ...[
            const SizedBox(width: 2),
            Icon(Icons.chevron_right, size: 10, color: color),
          ],
        ],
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
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
