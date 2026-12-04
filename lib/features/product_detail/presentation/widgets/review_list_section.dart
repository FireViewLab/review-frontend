import 'package:re_view_front/features/product_detail/presentation/widgets/review_card.dart';
import 'package:re_view_front/features/product_detail/presentation/view_models/review_list_query.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/review_photo_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/features/settings/presentation/providers/settings_providers.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_review.dart';

export 'package:re_view_front/features/product_detail/presentation/view_models/review_list_query.dart'
    show ReviewSortOption;
export 'package:re_view_front/features/product_detail/presentation/widgets/review_card.dart'
    show ReviewCard;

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
  ({
    List<ProductReview> source,
    ReviewListOptions options,
    ReviewListResult result,
  })?
  _cache;

  // The last list filter stays independent of the gallery view.
  bool _photoOnly = false;
  bool _photoView = false;
  bool _attentionOnly = false;
  int _visibleCount = _pageSize;

  ReviewListResult _reviewList(ReviewListOptions options) {
    final source = widget.reviews;
    final cached = _cache;
    if (cached != null &&
        identical(cached.source, source) &&
        cached.options == options) {
      return cached.result;
    }
    final result = prepareReviewList(source, options);
    _cache = (source: source, options: options, result: result);
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final preferences = ref.watch(confirmedDisplayPreferencesProvider);
    final sortOption =
        _selectedSort ??
        (preferences?.reviewSortOrder == 'HELPFUL'
            ? ReviewSortOption.helpful
            : ReviewSortOption.newest);
    final prepared = _reviewList((
      sort: sortOption,
      prioritizeVerified:
          _selectedSort == null &&
          (preferences?.prioritizeVerifiedReviews == true ||
              preferences?.reviewSortOrder == 'VERIFIED_RECENT'),
      hiddenRtiThreshold: !_showHidden && preferences?.hideRiskyReviews == true
          ? preferences!.rtiThreshold
          : null,
      photosOnly: _photoOnly || _photoView,
      attentionOnly: _attentionOnly,
    ));
    final reviews = prepared.reviews;
    final hiddenCount = prepared.hiddenCount;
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
        if (sortOption == ReviewSortOption.helpful &&
            !widget.reviews.any((r) => r.helpfulCount != null))
          Text(AppLocalizations.of(context).detailHelpfulUnavailable),
        ReviewPhotoToolbar(
          photoOnly: _photoOnly,
          photoView: _photoView,
          attentionOnly: _attentionOnly,
          loadedCount: widget.reviews.length,
          photoReviewCount: prepared.photoReviewCount,
          attentionReviewCount: prepared.attentionReviewCount,
          onPhotoOnlyChanged: (v) => setState(() => _photoOnly = v),
          onPhotoViewChanged: (v) => setState(() => _photoView = v),
          onAttentionOnlyChanged: (v) => setState(() {
            _attentionOnly = v;
            _visibleCount = _pageSize;
          }),
          sortControls: _FilterRow(
            sortOption: sortOption,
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
