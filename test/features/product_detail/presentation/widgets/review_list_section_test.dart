import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_review.dart';
import 'package:re_view_front/features/product_detail/presentation/widgets/review_list_section.dart';
import 'package:re_view_front/features/settings/presentation/providers/settings_providers.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  group(ReviewListSection, () {
    testWidgets(
      'changing sort resets pagination and more shows the next sorted reviews',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 8000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final reviews = List.generate(25, _review);
        final router = GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => Scaffold(
                body: SingleChildScrollView(
                  child: ReviewListSection(reviews: reviews),
                ),
              ),
            ),
          ],
        );
        addTearDown(router.dispose);
        await pumpApp(
          tester,
          ProviderScope(
            overrides: [
              savedDisplayPreferencesProvider.overrideWithValue(
                const AsyncData(null),
              ),
            ],
            child: localizedApp(router: router),
          ),
        );

        final l10n = AppLocalizations.of(
          tester.element(find.byType(ReviewListSection)),
        );
        final more = find.text(l10n.detailMoreReviewsRemaining(15));
        final lastPage = find.text(l10n.detailMoreReviewsRemaining(5));
        Iterable<int> displayedIds() => tester
            .widgetList<ReviewCard>(find.byType(ReviewCard))
            .map((card) => card.review.id);

        expect(displayedIds(), List.generate(10, (i) => 24 - i));
        await tester.tap(more);
        await tester.pump();
        expect(displayedIds(), List.generate(20, (i) => 24 - i));

        await tester.tap(find.text(l10n.settingsSortHelpful));
        await tester.pump();
        expect(displayedIds(), List.generate(10, (i) => i));
        expect(more, findsOneWidget);

        await tester.tap(more);
        await tester.pump();
        expect(displayedIds(), List.generate(20, (i) => i));

        await tester.tap(lastPage);
        await tester.pump();
        expect(displayedIds(), List.generate(25, (i) => i));
        expect(lastPage, findsNothing);
      },
    );
  });
}

ProductReview _review(int i) => ProductReview(
  id: i,
  authorName: 'user$i',
  authorAvatarUrl: '',
  rating: 4,
  content: '리뷰 내용 $i',
  createdAt: DateTime.utc(2026, 9, i + 1).toIso8601String().split('T').first,
  helpfulCount: 25 - i,
  platform: 'NAVER',
  isVerifiedPurchase: true,
  rtiScore: 80,
  rtiColor: 'GREEN',
  rtiLabel: '안전',
);
