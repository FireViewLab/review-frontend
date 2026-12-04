import 'package:flutter_test/flutter_test.dart';
import 'package:re_view_front/core/analysis/analysis_display.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_review.dart';
import 'package:re_view_front/features/product_detail/presentation/view_models/review_list_query.dart';

void main() {
  group('prepareReviewList', () {
    test('sorts newest first and puts invalid dates last', () {
      final source = List<ProductReview>.unmodifiable([
        _review(1, date: 'invalid', verified: true),
        _review(2, date: '2026-01-02'),
        _review(3, date: '2026.01.01', verified: true),
      ]);

      final newest = prepareReviewList(source, _options());
      final verifiedFirst = prepareReviewList(
        source,
        _options(prioritizeVerified: true),
      );

      expect(newest.reviews.map((review) => review.id), [2, 3, 1]);
      expect(verifiedFirst.reviews.map((review) => review.id), [3, 1, 2]);
      expect(source.map((review) => review.id), [1, 2, 3]);
    });

    test(
      'uses helpful votes, analysis scores and verified status for sorting',
      () {
        final source = [
          _review(
            1,
            helpful: 0,
            score: 90,
            analysis: const AnalysisDisplay(score: 0),
          ),
          _review(2, helpful: 5, score: 45, verified: true),
          _review(3, verified: true),
        ];
        for (final (sort, ids) in [
          (ReviewSortOption.helpful, [2, 1, 3]),
          (ReviewSortOption.rtiHigh, [2, 1, 3]),
          (ReviewSortOption.verified, [2, 3]),
        ]) {
          final result = prepareReviewList(source, _options(sort: sort));
          expect(
            result.reviews.map((review) => review.id),
            ids,
            reason: sort.name,
          );
        }
      },
    );

    test(
      'counts loaded photos and visible attention before applying toggles',
      () {
        const attention = AnalysisDisplay(contractVersion: 'v2', level: 'WARN');
        final source = [
          _review(
            1,
            score: 49,
            photos: ['https://example.test/hidden.jpg'],
            analysis: attention,
          ),
          _review(
            2,
            score: 50,
            photos: [' http://example.test/visible.jpg '],
            analysis: attention,
          ),
          _review(
            3,
            photos: ['/relative.jpg', 'https://user@example.test/photo.jpg'],
            analysis: attention,
          ),
          _review(4, score: 80, photos: ['https://example.test/safe.jpg']),
        ];

        final filtered = prepareReviewList(
          source,
          _options(
            hiddenRtiThreshold: 50,
            photosOnly: true,
            attentionOnly: true,
          ),
        );
        expect(filtered.reviews.map((review) => review.id), [2]);
        expect(filtered.hiddenCount, 1);
        expect(filtered.photoReviewCount, 3);
        expect(filtered.attentionReviewCount, 2);

        final photos = prepareReviewList(
          source,
          _options(sort: ReviewSortOption.withPhoto),
        );
        expect(
          photos.reviews.map((review) => review.id),
          unorderedEquals([1, 2, 4]),
        );
        expect(photos.hiddenCount, 0);
        expect(photos.attentionReviewCount, 3);
      },
    );
  });
}

ReviewListOptions _options({
  ReviewSortOption sort = ReviewSortOption.newest,
  bool prioritizeVerified = false,
  int? hiddenRtiThreshold,
  bool photosOnly = false,
  bool attentionOnly = false,
}) => (
  sort: sort,
  prioritizeVerified: prioritizeVerified,
  hiddenRtiThreshold: hiddenRtiThreshold,
  photosOnly: photosOnly,
  attentionOnly: attentionOnly,
);

ProductReview _review(
  int id, {
  String date = '2026.01.01',
  bool verified = false,
  int? helpful,
  int? score,
  List<String> photos = const [],
  AnalysisDisplay? analysis,
}) => ProductReview(
  id: id,
  authorName: 'Reviewer',
  authorAvatarUrl: null,
  rating: 4,
  content: 'Review',
  createdAt: date,
  platform: '',
  isVerifiedPurchase: verified,
  rtiScore: score,
  rtiColor: null,
  rtiLabel: null,
  helpfulCount: helpful,
  imageUrls: photos,
  analysis: analysis,
);
