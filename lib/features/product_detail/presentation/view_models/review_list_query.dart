import 'package:re_view_front/core/utils/product_image_urls.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_review.dart';

enum ReviewSortOption { newest, verified, withPhoto, rtiHigh, helpful }

typedef ReviewListOptions = ({
  ReviewSortOption sort,
  bool prioritizeVerified,
  int? hiddenRtiThreshold,
  bool photosOnly,
  bool attentionOnly,
});

typedef ReviewListResult = ({
  List<ProductReview> reviews,
  int hiddenCount,
  int photoReviewCount,
  int attentionReviewCount,
});

ReviewListResult prepareReviewList(
  List<ProductReview> reviews,
  ReviewListOptions options,
) {
  final hasPhotos = {
    for (final r in reviews)
      r: productImageUrls(additional: r.imageUrls).isNotEmpty,
  };
  final threshold = options.hiddenRtiThreshold;
  final availableReviews = reviews.where((review) {
    final score = review.rtiScore;
    return threshold == null || score == null || score >= threshold;
  }).toList();
  final attentionReviews = availableReviews
      .where((r) => r.analysisDisplay.isAttentionReview)
      .toList();
  var list = options.attentionOnly ? attentionReviews : availableReviews;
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
  if (options.prioritizeVerified) {
    list = [
      for (final r in list)
        if (r.isVerifiedPurchase) r,
      for (final r in list)
        if (!r.isVerifiedPurchase) r,
    ];
  }

  if (options.photosOnly) {
    list = list.where((r) => hasPhotos[r] == true).toList();
  }

  final sorted = switch (options.sort) {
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
  return (
    reviews: sorted,
    hiddenCount: reviews.length - availableReviews.length,
    photoReviewCount: hasPhotos.values.where((v) => v).length,
    attentionReviewCount: attentionReviews.length,
  );
}
