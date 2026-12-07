import 'package:flutter_test/flutter_test.dart';
import 'package:re_view_front/core/contracts/product_summary_dto.dart';

void main() {
  group(ProductSummaryDto, () {
    test('requires an external product identity', () {
      final result = ProductSummaryDto.fromJson({
        'productId': 42,
        'dataPlatform': 'naver',
        'externalId': 'naver-',
      });

      expect(result, isNull);
    });

    test('preserves the cart ID alias and matching shop fallback', () {
      final json = <String, dynamic>{
        'id': '42',
        'product_id': '690821524936079',
        'dataPlatform': ' NAVER ',
        'dataProductId': ' a-b ',
        'externalId': 'other-wrong',
        'platforms': [
          {'platform': 'other', 'price': 99},
          {
            'platform': 'NAVER',
            'price': '14900',
            'url': 'https://example.test/products/a-b',
          },
        ],
      };

      final catalogSummary = ProductSummaryDto.fromJson(json)!;
      final cartSummary = ProductSummaryDto.fromJson(json, cart: true)!;

      expect(catalogSummary.springProductId, 42);
      expect(cartSummary.springProductId, 690821524936079);
      expect(cartSummary.product.ref.externalId, 'naver-a-b');
      expect(cartSummary.product.price, 14900);
      expect(cartSummary.product.url, 'https://example.test/products/a-b');
    });

    test('distinguishes absent metrics from explicit zero values', () {
      const json = {'externalId': 'kurly-item', 'analysisStatus': 'DONE'};

      final absent = ProductSummaryDto.fromJson(json)!;
      final zero = ProductSummaryDto.fromJson({
        ...json,
        'avgRti': 0,
        'avgRating': 0,
        'reviewCount': 0,
      })!;

      expect(absent.catalogAnalysis, isNull);
      expect(absent.product.rating, isNull);
      expect(absent.product.reviewCount, isNull);
      expect(zero.catalogAnalysis?.averageRti, 0);
      expect(zero.product.rating, 0);
      expect(zero.product.reviewCount, 0);
    });

    test('preserves completed catalog analysis without a v2 score', () {
      final summary = ProductSummaryDto.fromJson({
        'externalId': 'kurly-item',
        'analysisStatus': 'DONE',
        'contractVersion': 'v4',
        'avgRti': 80,
        'analysisSampled': true,
        'analysisReviewCount': '3',
        'analysisSourceReviewCount': '9',
      })!;
      final analysis = summary.catalogAnalysis!;

      expect(analysis.analysisDisplay.isV2, isTrue);
      expect(analysis.averageRti, isNull);
      expect(analysis.sampled, isTrue);
      expect(analysis.reviewCount, 3);
      expect(analysis.sourceReviewCount, 9);
      expect(summary.product.reviewCount, 9);
    });
  });
}
