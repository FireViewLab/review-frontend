import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/app/router/route_paths.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/cart/domain/entities/cart_item.dart';
import 'package:re_view_front/features/cart/domain/entities/cart_summary.dart';
import 'package:re_view_front/features/cart/domain/repositories/cart_repository.dart';
import 'package:re_view_front/features/cart/presentation/pages/cart_page.dart';
import 'package:re_view_front/features/cart/presentation/providers/cart_providers.dart';
import 'package:re_view_front/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:re_view_front/features/wishlist/presentation/providers/wishlist_providers.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/error_view.dart';

import '../../../../helpers/pump_app.dart';

class _MockCartRepository extends Mock implements CartRepository {}

class _MockWishlistRepository extends Mock implements WishlistRepository {}

void main() {
  group(CartPage, () {
    const item = CartItem(
      cartItemId: 1,
      productId: 42,
      name: 'Cart item',
      imageUrl: '',
      price: 5000,
      quantity: 1,
      avgRti: null,
      rtiGrade: null,
      rtiColor: null,
      trustLevel: '',
      shippingFee: 0,
    );
    const summary = CartSummary(
      totalProductPrice: 5000,
      shippingFee: 0,
      discountAmount: 0,
      totalPayment: 5000,
    );
    const unavailable = Failure(message: 'Offline', kind: FailureKind.offline);
    late _MockCartRepository cart;
    late _MockWishlistRepository wishlist;

    setUp(() {
      cart = _MockCartRepository();
      wishlist = _MockWishlistRepository();
    });

    Future<void> pumpCart(WidgetTester tester) async {
      final router = GoRouter(
        initialLocation: RoutePaths.cart,
        routes: [
          GoRoute(path: RoutePaths.cart, builder: (_, _) => const CartPage()),
        ],
      );
      addTearDown(router.dispose);
      await pumpApp(
        tester,
        ProviderScope(
          overrides: [
            isLoggedInProvider.overrideWithValue(true),
            authSessionProvider.overrideWithValue((
              revision: 1,
              isLoggedIn: true,
            )),
            cartRepositoryProvider.overrideWithValue(cart),
            wishlistRepositoryProvider.overrideWithValue(wishlist),
          ],
          child: localizedApp(router: router),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('retrying a failed cart load displays the recovered item', (
      tester,
    ) async {
      when(
        cart.getCart,
      ).thenAnswer((_) async => const FailureResult(unavailable));
      await pumpCart(tester);
      final l10n = AppLocalizations.of(tester.element(find.byType(CartPage)));
      final retry = find.text(l10n.failureRetry);
      expect(find.byType(AppErrorView), findsOneWidget);
      expect(retry.hitTestable(), findsOneWidget);
      expect(find.text(item.name), findsNothing);

      when(cart.getCart).thenAnswer(
        (_) async => const Success((items: [item], summary: summary)),
      );
      await tester.tap(retry);
      await tester.pumpAndSettle();

      expect(retry, findsNothing);
      expect(find.text(item.name), findsOneWidget);
      verify(cart.getCart).called(2);
    });

    testWidgets(
      'save-for-later removal retry keeps the wishlist write single',
      (tester) async {
        when(cart.getCart).thenAnswer(
          (_) async => const Success((items: [item], summary: summary)),
        );
        when(
          () => wishlist.addWishlist(item.productId),
        ).thenAnswer((_) async => const Success<void>(null));
        when(
          () => cart.removeItem(item.productId),
        ).thenAnswer((_) async => const FailureResult(unavailable));
        await pumpCart(tester);
        final l10n = AppLocalizations.of(tester.element(find.byType(CartPage)));

        await tester.tap(find.text(l10n.cartSaveLater));
        await tester.pumpAndSettle();
        expect(find.text(l10n.cartWishlistRemovalFailed), findsOneWidget);
        expect(find.text(item.name), findsOneWidget);

        when(
          () => cart.removeItem(item.productId),
        ).thenAnswer((_) async => const Success<void>(null));
        when(cart.getCart).thenAnswer(
          (_) async => const Success((items: <CartItem>[], summary: summary)),
        );
        await tester.tap(find.text(l10n.cartRetryRemoval));
        await tester.pumpAndSettle();

        expect(find.text(l10n.cartRemoved), findsOneWidget);
        expect(find.text(item.name), findsNothing);
        verify(() => wishlist.addWishlist(item.productId)).called(1);
        verify(() => cart.removeItem(item.productId)).called(2);
      },
    );
  });
}
