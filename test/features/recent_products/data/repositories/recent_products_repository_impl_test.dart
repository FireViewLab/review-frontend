import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/config/app_config.dart';
import 'package:re_view_front/core/contracts/search_result_product.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/network/api_client.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/recent_products/data/repositories/recent_products_repository_impl.dart';

class _MockApiClient extends Mock implements ApiClient {}

void main() {
  group(RecentProductsRepositoryImpl, () {
    test(
      'keeps search aliases, recent order and the first entry per product',
      () async {
        final client = _MockApiClient();
        final config = AppConfig.fromEnvironment();
        final path = config.homeDashboardPath;
        when(() => client.get(path)).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: path),
            data: {
              'success': true,
              'data': {
                'recentProducts': [
                  {
                    'productId': '690821524936079',
                    'productName': 'First external product',
                    'dataPlatform': 'OLIVEYOUNG',
                    'dataProductId': 'test-id',
                    'subCategory': 'Skincare',
                    'lowestPrice': '14900',
                    'reviewCount': 0,
                    'avgRating': 0,
                  },
                  {
                    'id': 8,
                    'externalId': 'oliveyoung-test-id',
                    'name': 'Duplicate external product',
                  },
                  {'id': '27', 'name': 'First numeric product'},
                  {'id': 27, 'name': 'Duplicate numeric product'},
                  {'name': 'Missing identity'},
                  {'id': 28, 'name': '  '},
                  'Malformed row',
                ],
              },
            },
          ),
        );

        final result = await RecentProductsRepositoryImpl(
          client,
          config,
        ).getRecentProducts();

        expect(result, isA<Success<List<SearchResultProduct>>>());
        final products = (result as Success<List<SearchResultProduct>>).value;
        expect(products.map((product) => product.name), [
          'First external product',
          'First numeric product',
        ]);
        final external = products.first;
        expect(external.id, 690821524936079);
        expect(external.detailPath, '/product/oliveyoung/test-id');
        expect(external.categoryDisplayName, 'Skincare');
        expect(external.platform, '올리브영');
        expect(external.price, 14900);
        expect(external.reviewCount, 0);
        expect(external.avgRating, 0);
        expect(products.last.detailPath, '/product/27');
        expect(products.last.price, isNull);
      },
    );

    test(
      'maps a malformed dashboard history to a bad-response failure',
      () async {
        final client = _MockApiClient();
        final config = AppConfig.fromEnvironment();
        final path = config.homeDashboardPath;
        when(() => client.get(path)).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: path),
            data: {
              'success': true,
              'data': {'recentProducts': null},
            },
          ),
        );

        final result = await RecentProductsRepositoryImpl(
          client,
          config,
        ).getRecentProducts();

        expect(
          result,
          isA<FailureResult<List<SearchResultProduct>>>()
              .having(
                (result) => result.failure.kind,
                'kind',
                FailureKind.badResponse,
              )
              .having(
                (result) => result.failure.cause,
                'cause',
                isA<FormatException>(),
              ),
        );
      },
    );
  });
}
