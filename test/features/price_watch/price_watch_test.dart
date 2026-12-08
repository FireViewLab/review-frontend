import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/external_product/domain/entities/external_product_ref.dart';
import 'package:re_view_front/features/price_watch/data/dtos/price_watch_dto.dart';
import 'package:re_view_front/features/price_watch/data/repositories/price_watch_repository_impl.dart';
import 'package:re_view_front/features/price_watch/domain/entities/price_watch.dart';
import 'package:re_view_front/features/price_watch/presentation/providers/price_watch_providers.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_item.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_summary.dart';
import 'package:re_view_front/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:re_view_front/features/wishlist/presentation/providers/wishlist_providers.dart';
import 'package:re_view_front/features/wishlist/presentation/view_models/wishlist_state.dart';

class _MockWishlistRepository extends Mock implements WishlistRepository {}

void main() {
  const product = ExternalProductRef(platform: 'shop', productId: 'test-id');
  const offer = {
    'externalId': 'shop-test-id',
    'variantKey': 'large',
    'currency': 'KRW',
  };
  const previous = {
    ...offer,
    'price': 10000,
    'observedAt': '2025-01-01T10:00:00+09:00',
  };
  const current = {
    ...offer,
    'price': 8000,
    'observedAt': '2025-01-02T01:00:00Z',
  };

  group(PriceWatchDto, () {
    test('validates product identity and parses zoned offer observations', () {
      const dto = PriceWatchDto({
        'externalId': 'shop-test-id',
        'subscribed': true,
        'previous': previous,
        'current': current,
      });
      final watch = dto.toEntity(product)!;

      expect(watch.product, product);
      expect(watch.subscribed, isTrue);
      expect(watch.previous?.observedAt, DateTime.utc(2025, 1, 1, 1));
      expect(watch.current?.price, 8000);
      expect(
        dto.toEntity(
          const ExternalProductRef(platform: 'shop', productId: 'other'),
        ),
        isNull,
      );
    });

    test('omits a price observation without a time zone', () {
      final dto = PriceWatchDto({
        'externalId': 'shop-test-id',
        'subscribed': false,
        'previous': previous,
        'current': {...current, 'observedAt': '2025-01-02T01:00:00'},
      });
      final watch = dto.toEntity(product)!;
      expect(watch.previous, isNotNull);
      expect(watch.current, isNull);
      expect(watch.decrease, isNull);
    });
  });

  group(PriceWatch, () {
    test('reports a decrease only while both observations match the offer', () {
      const comparable = PriceWatchDto({
        'externalId': 'shop-test-id',
        'subscribed': false,
        'previous': previous,
        'current': current,
      });
      final mismatched = PriceWatchDto({
        'externalId': 'shop-test-id',
        'subscribed': false,
        'previous': previous,
        'current': {...current, 'variantKey': 'small'},
      });

      final comparison = comparable.toEntity(product)!;
      expect(comparison.decrease, 2000);
      expect(comparison.decreasePercent, 20);
      expect(mismatched.toEntity(product)?.decrease, isNull);
    });
  });

  group(UnconfiguredPriceWatchRepository, () {
    test(
      'keeps the provider unavailable for both reads and subscription changes',
      () async {
        final container = ProviderContainer.test();
        final repository = container.read(priceWatchRepositoryProvider);
        expect(repository.isConfigured, isFalse);
        expect(repository.unavailableReason, isNotEmpty);
        final unavailable = isA<FailureResult<PriceWatch>>().having(
          (result) => result.failure.message,
          'message',
          repository.unavailableReason,
        );

        expect(await repository.getWatch(product), unavailable);
        expect(await repository.setSubscribed(product, true), unavailable);
        expect(
          container.read(priceWatchRepositoryProvider).isConfigured,
          isFalse,
        );
      },
    );
  });

  group('Wishlist state used by price watch', () {
    test('keeps the last price-drop data when refreshing fails', () async {
      const item = WishlistItem(
        productId: 42,
        name: 'Saved product',
        imageUrl: '',
        price: 8000,
        category: '',
        categoryDisplayName: null,
        avgRti: null,
        rtiGrade: null,
        rtiColor: null,
        reviewCount: null,
        avgRating: null,
        isPriceDrop: true,
        isNewAlert: false,
      );
      final repository = _MockWishlistRepository();
      when(repository.getWishlist).thenAnswer(
        (_) async => const Success((
          items: [item],
          summary: WishlistSummary(
            priceDropCount: 1,
            newAlertCount: 0,
            totalReviewCount: 0,
          ),
        )),
      );
      final container = ProviderContainer.test(
        overrides: [
          isLoggedInProvider.overrideWithValue(true),
          authSessionProvider.overrideWithValue((
            revision: 1,
            isLoggedIn: true,
          )),
          wishlistRepositoryProvider.overrideWithValue(repository),
        ],
      );
      final subscription = container.listen(
        wishlistViewModelProvider,
        (_, _) {},
      );
      await Future<void>.delayed(Duration.zero);

      expect(subscription.read(), isA<WishlistSuccess>());
      when(repository.getWishlist).thenAnswer(
        (_) async => const FailureResult(Failure(message: 'Could not refresh')),
      );
      await container.read(wishlistViewModelProvider.notifier).load();

      expect(
        subscription.read(),
        isA<WishlistSuccess>()
            .having(
              (state) => state.items.where((item) => item.isPriceDrop),
              'price drops',
              [item],
            )
            .having(
              (state) => state.errorMessage,
              'refresh error',
              'Could not refresh',
            ),
      );
    });
  });
}
