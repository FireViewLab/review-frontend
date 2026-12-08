import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/config/app_config.dart';
import 'package:re_view_front/core/network/api_client.dart';
import 'package:re_view_front/features/landing/data/datasources/landing_remote_data_source.dart';

class _MockApiClient extends Mock implements ApiClient {}

void main() {
  group(LandingRemoteDataSourceImpl, () {
    test('parses the first featured product with dashboard aliases', () async {
      final client = _MockApiClient();
      final config = AppConfig.fromEnvironment();
      final path = config.productPath;
      when(() => client.get(path)).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: path),
          data: {
            'success': true,
            'data': [
              {
                'product_id': 690821524936079,
                'productName': 'Featured product',
                'store': 'Market',
                'salePrice': '12,345',
                'reviewCount': 0,
                'rating': 0,
                'externalId': 'kurly-an-id',
              },
              {'id': 8, 'name': 'Second product'},
            ],
          },
        ),
      );

      final product = (await LandingRemoteDataSourceImpl(
        apiClient: client,
        config: config,
      ).getFeaturedProduct())!.toEntity();

      expect(product.id, '690821524936079');
      expect(product.name, 'Featured product');
      expect(product.storeName, 'Market');
      expect(product.price, 12345);
      expect(product.reviewCount, 0);
      expect(product.rating, 0);
      expect(product.detailPath, '/product/kurly/an-id');
    });
  });
}
