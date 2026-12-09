import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/app/router/route_paths.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_item.dart';
import 'package:re_view_front/features/wishlist/domain/entities/wishlist_summary.dart';
import 'package:re_view_front/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:re_view_front/features/wishlist/presentation/pages/wishlist_page.dart';
import 'package:re_view_front/features/wishlist/presentation/providers/wishlist_providers.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/error_view.dart';

import '../../../../helpers/pump_app.dart';

class _MockWishlistRepository extends Mock implements WishlistRepository {}

void main() {
  group(WishlistPage, () {
    testWidgets('retrying a failed wishlist load displays the recovered item', (
      tester,
    ) async {
      final wishlist = _MockWishlistRepository();
      when(wishlist.getWishlist).thenAnswer(
        (_) async => const FailureResult(
          Failure(message: 'Offline', kind: FailureKind.offline),
        ),
      );
      final router = GoRouter(
        initialLocation: RoutePaths.wishlist,
        routes: [
          GoRoute(
            path: RoutePaths.wishlist,
            builder: (_, _) => const WishlistPage(),
          ),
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
            wishlistRepositoryProvider.overrideWithValue(wishlist),
          ],
          child: localizedApp(router: router),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = AppLocalizations.of(
        tester.element(find.byType(WishlistPage)),
      );
      final retry = find.text(l10n.failureRetry);
      expect(find.byType(AppErrorView), findsOneWidget);
      expect(retry.hitTestable(), findsOneWidget);

      const item = WishlistItem(
        productId: 42,
        name: 'Wishlist item',
        imageUrl: '',
        price: 5000,
        category: '',
        categoryDisplayName: null,
        avgRti: null,
        rtiGrade: null,
        rtiColor: null,
        reviewCount: null,
        avgRating: null,
        isPriceDrop: false,
        isNewAlert: false,
      );
      when(wishlist.getWishlist).thenAnswer(
        (_) async => const Success((
          items: [item],
          summary: WishlistSummary(
            priceDropCount: 0,
            newAlertCount: 0,
            totalReviewCount: 0,
          ),
        )),
      );
      await tester.tap(retry);
      await tester.pumpAndSettle();

      expect(retry, findsNothing);
      expect(find.text(item.name), findsOneWidget);
      verify(wishlist.getWishlist).called(2);
    });
  });
}
