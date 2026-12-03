import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_item.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_summary.dart';
import 'package:re_view_front/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:re_view_front/features/wishlist/presentation/providers/wishlist_providers.dart';

void main() {
  test('returns false without calling wishlist APIs when logged out', () async {
    final repository = _FakeWishlistRepository();
    final container = _buildContainer(
      repository: repository,
      isLoggedIn: false,
    );
    addTearDown(container.dispose);

    final isWishlisted = await container.read(wishlistButtonProvider(8).future);
    await container.read(wishlistButtonProvider(8).notifier).toggle();

    expect(isWishlisted, isFalse);
    expect(repository.getWishlistCalls, 0);
    expect(repository.checkWishlistCalls, 0);
    expect(repository.addWishlistCalls, 0);
    expect(repository.removeWishlistCalls, 0);
  });

  test(
    'uses one wishlist snapshot for count and product button states',
    () async {
      final repository = _FakeWishlistRepository(
        items: [_wishlistItem(productId: 8)],
      );
      final container = _buildContainer(
        repository: repository,
        isLoggedIn: true,
      );
      addTearDown(container.dispose);

      final itemCount = await container.read(wishlistItemCountProvider.future);
      final savedProduct = await container.read(
        wishlistButtonProvider(8).future,
      );
      final unsavedProduct = await container.read(
        wishlistButtonProvider(18).future,
      );

      expect(itemCount, 1);
      expect(savedProduct, isTrue);
      expect(unsavedProduct, isFalse);
      expect(repository.getWishlistCalls, 1);
      expect(repository.checkWishlistCalls, 0);
    },
  );

  test('retries a failed wishlist snapshot when observed again', () async {
    const failure = Failure(message: 'temporary error');
    final repository = _FakeWishlistRepository(
      items: [_wishlistItem(productId: 8)],
    )..lookupFailure = failure;
    var revision = 0;
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        authSessionProvider.overrideWith(
          (_) => (revision: revision, isLoggedIn: true),
        ),
        wishlistRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(wishlistItemCountProvider, (_, _) {});
    await expectLater(
      container.read(wishlistItemCountProvider.future),
      throwsA(same(failure)),
    );
    subscription.close();
    await container.pump();

    repository.lookupFailure = null;
    expect(await container.read(wishlistItemCountProvider.future), 1);
    await container.pump();
    expect(
      await container.read(wishlistProductIdsProvider.future),
      equals({8}),
    );
    expect(repository.getWishlistCalls, 2);

    revision++;
    container.invalidate(authSessionProvider);
    expect(await container.read(wishlistItemCountProvider.future), 1);
    expect(repository.getWishlistCalls, 3);
  });

  test('retries the wishlist snapshot from an active failed button', () async {
    const failure = Failure(message: 'temporary error');
    final repository = _FakeWishlistRepository(
      items: [_wishlistItem(productId: 8)],
    )..lookupFailure = failure;
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        isLoggedInProvider.overrideWithValue(true),
        wishlistRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);
    final button = wishlistButtonProvider(8);
    final subscription = container.listen(button, (_, _) {});
    addTearDown(subscription.close);
    await expectLater(container.read(button.future), throwsA(same(failure)));

    repository.lookupFailure = null;
    await container.read(button.notifier).toggle();
    expect(await container.read(button.future), isTrue);
    expect(repository.getWishlistCalls, 2);
    expect(repository.addWishlistCalls, 0);
    expect(repository.removeWishlistCalls, 0);
  });
}

ProviderContainer _buildContainer({
  required _FakeWishlistRepository repository,
  required bool isLoggedIn,
}) {
  return ProviderContainer(
    overrides: [
      isLoggedInProvider.overrideWithValue(isLoggedIn),
      wishlistRepositoryProvider.overrideWithValue(repository),
    ],
  );
}

WishlistItem _wishlistItem({required int productId}) {
  return WishlistItem(
    productId: productId,
    name: '상품',
    imageUrl: 'https://example.com/product.png',
    price: 1000,
    category: 'general',
    categoryDisplayName: '일반',
    avgRti: 80,
    rtiGrade: 'A',
    rtiColor: '#2563EB',
    reviewCount: 10,
    avgRating: 4.5,
    isPriceDrop: false,
    isNewAlert: false,
  );
}

class _FakeWishlistRepository implements WishlistRepository {
  _FakeWishlistRepository({this.items = const []});

  final List<WishlistItem> items;
  Failure? lookupFailure;
  int getWishlistCalls = 0;
  int checkWishlistCalls = 0;
  int addWishlistCalls = 0;
  int removeWishlistCalls = 0;

  @override
  Future<Result<({List<WishlistItem> items, WishlistSummary summary})>>
  getWishlist() async {
    getWishlistCalls += 1;
    if (lookupFailure case final failure?) return FailureResult(failure);
    return Success((
      items: items,
      summary: const WishlistSummary(
        priceDropCount: 0,
        newAlertCount: 0,
        totalReviewCount: 0,
      ),
    ));
  }

  @override
  Future<Result<void>> addWishlist(int productId) async {
    addWishlistCalls += 1;
    return const Success(null);
  }

  @override
  Future<Result<void>> removeWishlist(int productId) async {
    removeWishlistCalls += 1;
    return const Success(null);
  }

  @override
  Future<Result<bool>> checkWishlist(int productId) async {
    checkWishlistCalls += 1;
    return const FailureResult(Failure(message: 'unexpected check call'));
  }
}
