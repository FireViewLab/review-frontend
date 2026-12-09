import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/external_product/domain/entities/external_product_ref.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_detail.dart';
import 'package:re_view_front/features/product_detail/domain/repositories/product_detail_repository.dart';
import 'package:re_view_front/features/product_detail/presentation/providers/product_detail_providers.dart';
import 'package:re_view_front/features/recent_products/presentation/providers/recent_products_providers.dart';

class _MockDetailRepository extends Mock implements ProductDetailRepository {}

class _MockDetail extends Mock implements ProductDetail {}

void main() {
  group(RecentViewRecorder, () {
    test(
      'records after an explicit retry and ignores duplicate requests',
      () async {
        const product = ExternalProductRef(
          platform: 'shop',
          productId: 'test-id',
        );
        const id = 42;
        final detail = _MockDetail();
        when(() => detail.id).thenReturn(id);
        when(() => detail.externalRef).thenReturn(product);
        final repository = _MockDetailRepository();
        final first = Completer<Result<ProductDetail>>();
        final retry = Completer<Result<ProductDetail>>();
        when(
          () => repository.getProductDetail(id),
        ).thenAnswer((_) => first.future);
        final container = ProviderContainer.test(
          overrides: [
            isLoggedInProvider.overrideWithValue(true),
            productDetailRepositoryProvider.overrideWithValue(repository),
          ],
        );
        final provider = recentViewRecordProvider(product);
        final subscription = container.listen(provider, (_, _) {});
        final recorder = container.read(provider.notifier);

        expect(subscription.read(), RecentViewStatus.idle);
        final recording = recorder.record(id);
        expect(subscription.read(), RecentViewStatus.recording);
        await recorder.record(id);
        first.complete(const FailureResult(Failure(message: 'Offline')));
        await recording;
        expect(subscription.read(), RecentViewStatus.failed);
        await recorder.record(id);
        verify(() => repository.getProductDetail(id)).called(1);

        when(
          () => repository.getProductDetail(id),
        ).thenAnswer((_) => retry.future);
        final recordingAgain = recorder.record(id, retry: true);
        expect(subscription.read(), RecentViewStatus.recording);
        retry.complete(Success(detail));
        await recordingAgain;
        expect(subscription.read(), RecentViewStatus.recorded);
        await recorder.record(id, retry: true);
        verify(() => repository.getProductDetail(id)).called(1);
        verifyNoMoreInteractions(repository);
      },
    );
  });
}
