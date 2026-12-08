import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/network/api_client.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/payments/data/test_payment_contract.dart';
import 'package:re_view_front/features/payments/data/test_payment_dto.dart';
import 'package:re_view_front/features/payments/data/test_payment_repository_impl.dart';
import 'package:re_view_front/features/payments/domain/entities/test_payment.dart';
import 'package:re_view_front/features/payments/domain/repositories/test_payment_repository.dart';
import 'package:re_view_front/features/payments/presentation/providers/test_payment_providers.dart';
import 'package:re_view_front/features/payments/presentation/view_models/test_payment_view_model.dart';

class _MockApiClient extends Mock implements ApiClient {}

class _MockPaymentRepository extends Mock implements TestPaymentRepository {}

void main() {
  const contract = TestPaymentContract(
    catalogPath: '/api/test/offers',
    ordersPath: '/api/test/orders',
    confirmPath: '/api/test/confirm',
  );
  const cartOrder = <String, dynamic>{
    'testOnly': true,
    'currency': 'KRW',
    'purpose': 'CART',
    'amount': 5000,
    'quoteId': 'quote-1',
    'orderName': 'Cart order',
    'orderId': 'order-1',
    'customerKey': 'test-user',
    'status': 'PAID',
    'cartReconciled': true,
  };

  group(TestPaymentDto, () {
    test('parses a reconciled paid cart order and preserves the quote ID', () {
      final order = TestPaymentDto.order(cartOrder, cart: true);
      expect(order.id, 'order-1');
      expect(order.offerCode, 'quote-1');
      expect(order.amount, 5000);
      expect(order.isPaid, isTrue);
    });

    test(
      'rejects paid cart orders without reconciliation or test metadata',
      () {
        for (final invalid in [
          {'cartReconciled': false},
          {'testOnly': false},
          {'currency': 'USD'},
        ]) {
          expect(
            () => TestPaymentDto.order({...cartOrder, ...invalid}, cart: true),
            throwsFormatException,
          );
        }
      },
    );
  });

  group(TestPaymentRepositoryImpl, () {
    test('maps a transport timeout when fetching an order', () async {
      final client = _MockApiClient();
      const path = '/api/test/orders/order-1';
      when(() => client.get(path)).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: path),
          type: DioExceptionType.receiveTimeout,
        ),
      );

      final result = await TestPaymentRepositoryImpl(
        client,
        contract,
      ).getOrder('order-1');

      expect(
        result,
        isA<FailureResult<TestPaymentOrder>>()
            .having(
              (result) => result.failure.kind,
              'kind',
              FailureKind.timeout,
            )
            .having((result) => result.failure.code, 'code', 'receiveTimeout'),
      );
    });

    test('returns the server code when the test catalog is rejected', () async {
      final client = _MockApiClient();
      when(() => client.get(contract.catalogPath)).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: contract.catalogPath),
          data: {
            'success': false,
            'message': 'Disabled',
            'errorCode': 'TEST_DISABLED',
          },
        ),
      );

      final result = await TestPaymentRepositoryImpl(
        client,
        contract,
      ).getOffers();

      expect(
        result,
        isA<FailureResult<List<TestPaymentOffer>>>()
            .having(
              (result) => result.failure.kind,
              'kind',
              FailureKind.badResponse,
            )
            .having((result) => result.failure.code, 'code', 'TEST_DISABLED'),
      );
    });
  });

  group(TestPaymentViewModel, () {
    test(
      'rechecks an ambiguous approval once and reports a verified paid order',
      () async {
        const pending = TestPaymentOrder(
          id: 'order-1',
          name: 'Test order',
          amount: 5000,
          offerCode: 'PLUS',
          customerKey: 'test-user',
          status: 'PENDING',
        );
        const paid = TestPaymentOrder(
          id: 'order-1',
          name: 'Test order',
          amount: 5000,
          offerCode: 'PLUS',
          customerKey: 'test-user',
          status: 'PAID',
        );
        final repository = _MockPaymentRepository();
        final approval = Completer<Result<TestPaymentOrder>>();
        final statuses = [pending, paid].iterator;
        when(() => repository.getOrder(pending.id)).thenAnswer((_) async {
          expect(statuses.moveNext(), isTrue);
          return Success(statuses.current);
        });
        when(
          () => repository.confirm(pending.id, 'test-key', pending.amount),
        ).thenAnswer((_) => approval.future);
        final container = ProviderContainer.test(
          overrides: [
            testPaymentContractProvider.overrideWithValue(contract),
            testPaymentClientKeyProvider.overrideWithValue(
              'test_gck_placeholder',
            ),
            isLoggedInProvider.overrideWithValue(true),
            authSessionProvider.overrideWithValue((
              revision: 1,
              isLoggedIn: true,
            )),
            testPaymentRepositoryProvider.overrideWithValue(repository),
          ],
        );
        final subscription = container.listen(
          testPaymentViewModelProvider,
          (_, _) {},
        );
        final viewModel = container.read(testPaymentViewModelProvider.notifier);

        expect(subscription.read().order, isNull);
        final restoration = viewModel.restore(
          Uri.parse(
            '/payments/test?orderId=order-1&result=success&amount=5000&paymentKey=test-key',
          ),
        );
        expect(subscription.read().isBusy, isTrue);
        approval.complete(
          const FailureResult(
            Failure(message: 'Timeout', kind: FailureKind.timeout),
          ),
        );
        await restoration;

        expect(subscription.read().isBusy, isFalse);
        expect(subscription.read().order, same(paid));
        verifyInOrder([
          () => repository.getOrder(pending.id),
          () => repository.confirm(pending.id, 'test-key', pending.amount),
          () => repository.getOrder(pending.id),
        ]);
        verifyNoMoreInteractions(repository);
      },
    );
  });
}
