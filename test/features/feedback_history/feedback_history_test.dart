import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/network/api_response.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/feedback_history/data/datasources/feedback_history_remote_data_source.dart';
import 'package:re_view_front/features/feedback_history/data/dtos/feedback_item_dto.dart';
import 'package:re_view_front/features/feedback_history/data/repositories/feedback_history_repository_impl.dart';
import 'package:re_view_front/features/feedback_history/domain/entities/feedback_item.dart';
import 'package:re_view_front/features/feedback_history/domain/repositories/feedback_history_repository.dart';
import 'package:re_view_front/features/feedback_history/presentation/providers/feedback_history_providers.dart';
import 'package:re_view_front/features/feedback_history/presentation/view_models/feedback_history_state.dart';
import 'package:re_view_front/features/feedback_history/presentation/view_models/feedback_history_view_model.dart';

class _MockSource extends Mock implements FeedbackHistoryRemoteDataSource {}

class _MockRepository extends Mock implements FeedbackHistoryRepository {}

void main() {
  const json = <String, dynamic>{
    'feedbackId': '12',
    'product_id': '45',
    'productExternalId': 'shop-test-product',
    'externalReviewId': '0017',
    'feedbackStatus': 'RECEIVED',
    'reviewContentSummary': 'Original review',
    'created_at': '2026-01-02T03:04:05Z',
    'step': '2',
  };

  group(FeedbackItemDto, () {
    test('maps legacy aliases and preserves nullable IDs and timestamps', () {
      final item = FeedbackItemDto.fromList([null, json]).single.toEntity();
      expect(item.id, 12);
      expect(item.productId, 45);
      expect(item.productExternalId, 'shop-test-product');
      expect(item.reviewId, isNull);
      expect(item.externalReviewId, '0017');
      expect(item.status, 'RECEIVED');
      expect(item.reviewContent, 'Original review');
      expect(item.currentStep, 2);
      expect(item.createdAt, DateTime.utc(2026, 1, 2, 3, 4, 5));
    });
  });

  group(FeedbackHistoryRepositoryImpl, () {
    test('preserves a server rejection message and code', () async {
      final source = _MockSource();
      when(source.getFeedbackHistory).thenThrow(
        const ApiResponseException(
          message: 'History unavailable',
          code: 'HISTORY_UNAVAILABLE',
        ),
      );

      final result = await FeedbackHistoryRepositoryImpl(
        source,
      ).getFeedbackHistory();
      expect(
        result,
        isA<FailureResult<List<FeedbackItem>>>()
            .having(
              (result) => result.failure.kind,
              'kind',
              FailureKind.badResponse,
            )
            .having(
              (result) => result.failure.code,
              'code',
              'HISTORY_UNAVAILABLE',
            )
            .having(
              (result) => result.failure.serverMessage,
              'server message',
              'History unavailable',
            ),
      );
    });
  });

  group(FeedbackHistoryViewModel, () {
    test(
      'loads successfully and marks the next request as a refresh',
      () async {
        final repository = _MockRepository();
        final first = Completer<Result<List<FeedbackItem>>>();
        final refresh = Completer<Result<List<FeedbackItem>>>();
        final item = FeedbackItemDto.fromJson(json).toEntity();
        const failure = Failure(message: 'Refresh failed');
        when(repository.getFeedbackHistory).thenAnswer((_) => first.future);
        final container = ProviderContainer.test(
          overrides: [
            isLoggedInProvider.overrideWithValue(true),
            feedbackHistoryRepositoryProvider.overrideWithValue(repository),
          ],
        );
        final viewModel = container.read(
          feedbackHistoryViewModelProvider.notifier,
        );

        expect(
          container.read(feedbackHistoryViewModelProvider),
          isA<FeedbackHistoryInitial>(),
        );
        final loading = viewModel.load();
        expect(
          container.read(feedbackHistoryViewModelProvider),
          isA<FeedbackHistoryLoading>().having(
            (state) => state.isRefresh,
            'refresh',
            isFalse,
          ),
        );
        first.complete(Success([item]));
        await loading;
        expect(
          container.read(feedbackHistoryViewModelProvider),
          isA<FeedbackHistorySuccess>().having(
            (state) => state.items,
            'items',
            [item],
          ),
        );

        when(repository.getFeedbackHistory).thenAnswer((_) => refresh.future);
        final refreshing = viewModel.load();
        expect(
          container.read(feedbackHistoryViewModelProvider),
          isA<FeedbackHistoryLoading>().having(
            (state) => state.isRefresh,
            'refresh',
            isTrue,
          ),
        );
        refresh.complete(const FailureResult(failure));
        await refreshing;
        expect(
          container.read(feedbackHistoryViewModelProvider),
          isA<FeedbackHistoryFailure>().having(
            (state) => state.failure,
            'failure',
            same(failure),
          ),
        );
      },
    );
  });
}
