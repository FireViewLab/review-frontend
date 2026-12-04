import 'package:flutter_test/flutter_test.dart';
import 'package:re_view_front/features/search/presentation/models/search_filter_url_codec.dart';
import 'package:re_view_front/features/search/presentation/models/search_view_mode.dart';
import 'package:re_view_front/features/search/presentation/view_models/search_results_state.dart';

void main() {
  group(SearchFilterUrlCodec, () {
    test('round-trips a shared search with canonical filter values', () {
      final url = Uri(
        path: '/search',
        queryParameters: {
          'q': '공유 검색',
          'order': 'priceHigh',
          'page': '4',
          'size': '60',
          'view': 'list',
          'min': ' 90,000 ',
          'max': '10,000',
          'rti': '0',
          'mall': '컬리',
          'qf': 'RTI 80+',
          'cat': '분류 B||분류 A|분류 B',
          'attr': '가격 정보 없음만|unknown|분석 전만',
          'review': 'unknown|리뷰 50개 이상',
        },
      );
      final decoded = SearchFilterUrlCodec.decode(url.queryParameters);
      expect(decoded.sort, SearchSortOption.priceHigh);
      expect(decoded.page, 4);
      expect(decoded.pageSize, 60);
      expect(decoded.viewMode, SearchViewMode.list);
      expect(decoded.priceBounds, (10000, 90000));
      expect(decoded.minimumRti, 0);
      expect(decoded.facets.categories, {'분류 A', '분류 B'});
      final encoded = SearchFilterUrlCodec.encode(decoded);
      expect(encoded, {
        'order': 'priceHigh',
        'page': '4',
        'size': '60',
        'view': 'list',
        'min': '10000',
        'max': '90000',
        'rti': '0',
        'mall': '컬리',
        'qf': 'RTI 80+',
        'cat': '분류 A|분류 B',
        'attr': '가격 정보 없음만|분석 전만',
        'review': '리뷰 50개 이상',
      });
      expect(
        SearchFilterUrlCodec.encode(SearchFilterUrlCodec.decode(encoded)),
        encoded,
      );
    });

    test('restores defaults and keeps the entry sort for an unknown order', () {
      final decoded = SearchFilterUrlCodec.decode({
        'order': 'unknown',
        'page': '0',
        'size': '15',
        'view': 'unknown',
        'rti': 'infinite',
        'min': '-1',
        'max': 'bad',
        'mall': '',
      }, initialSort: SearchSortOption.priceLow);
      expect(decoded.sort, SearchSortOption.priceLow);
      expect(decoded.page, 1);
      expect(decoded.pageSize, 30);
      expect(decoded.viewMode, SearchViewMode.grid);
      expect(decoded.priceBounds, (null, null));
      expect(decoded.minimumRti, isNull);
      expect(
        SearchFilterUrlCodec.needsFacetValidation(decoded.facets),
        isFalse,
      );
      expect(
        SearchFilterUrlCodec.encode(
          decoded,
          initialSort: SearchSortOption.priceLow,
        ),
        isEmpty,
      );

      final unsupported = SearchFilterUrlCodec.decode({
        'order': 'newest',
        'rti': '200',
      }, initialSort: SearchSortOption.priceLow);
      expect(unsupported.sort, SearchSortOption.accuracy);
      expect(unsupported.minimumRti, 100);
      expect(
        SearchFilterUrlCodec.encode(
          unsupported,
          initialSort: SearchSortOption.priceLow,
        ),
        {'order': 'accuracy', 'rti': '100'},
      );
    });

    test('uses the first valid named price range ahead of manual bounds', () {
      final named = SearchFilterUrlCodec.decode({
        'price': 'unknown|30만원 이상|1만원 이하',
        'min': '2000',
        'max': '9000',
      });
      expect(named.priceRanges, {'30만원 이상'});
      expect(named.priceBounds, (300000, null));
      expect(SearchFilterUrlCodec.encode(named), {'price': '30만원 이상'});

      final manual = SearchFilterUrlCodec.decode({
        'price': 'unknown',
        'max': '0',
      });
      expect(manual.priceRanges, isEmpty);
      expect(manual.priceBounds, (null, 0));
      expect(SearchFilterUrlCodec.encode(manual), {'max': '0'});
    });

    test('keeps unrelated parameters and clears superseded filter keys', () {
      final uri = Uri.parse(
        '/search?q=masked&sort=best&campaign=fall&page=2&mall=old',
      );
      expect(SearchFilterUrlCodec.pickFilters(uri.queryParameters), {
        'page': '2',
        'mall': 'old',
      });
      final updated = SearchFilterUrlCodec.replaceFilters(uri, {
        'view': 'list',
      });
      expect(updated.path, '/search');
      expect(updated.queryParameters, {
        'q': 'masked',
        'sort': 'best',
        'campaign': 'fall',
        'view': 'list',
      });
    });

    test(
      'normalizes the mall and validates facets without mutating the input',
      () {
        final facets = SearchFilterUrlCodec.decode({
          'mall': '  Ku_Rly  ',
          'cat': '뷰티|unknown',
          'qf': 'unknown',
        }).facets;
        expect(SearchFilterUrlCodec.needsFacetValidation(facets), isTrue);
        final validated = SearchFilterUrlCodec.validateFacets(
          facets,
          quickFilters: ['뷰티'],
          categories: {'뷰티'},
          platforms: ['컬리'],
        );
        expect(validated.brand, '컬리');
        expect(validated.categories, {'뷰티'});
        expect(validated.quickFilter, '전체');
        expect(facets.categories, {'뷰티', 'unknown'});
        expect(facets.brand, '  Ku_Rly  ');
      },
    );
  });
}
