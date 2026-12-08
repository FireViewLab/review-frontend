import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/features/payments/data/cart_checkout_contract.dart';
import 'package:re_view_front/features/payments/data/cart_checkout_repository_impl.dart';
import 'package:re_view_front/features/payments/domain/entities/cart_checkout.dart';
import 'package:re_view_front/features/payments/domain/repositories/test_payment_repository.dart';
import 'package:re_view_front/features/payments/presentation/providers/test_payment_providers.dart';

final _cartCheckoutContractProvider = Provider<CartCheckoutContract?>(
  (ref) => CartCheckoutContract.fromEnvironment(),
);

final cartCheckoutConfigProvider =
    Provider<({bool hasContract, Override paymentContractOverride})>((ref) {
      final contract = ref.watch(_cartCheckoutContractProvider);
      return (
        hasContract: contract != null,
        paymentContractOverride: testPaymentContractProvider.overrideWithValue(
          contract?.payment,
        ),
      );
    });

typedef CartCheckoutRepositoryFactory =
    TestPaymentRepository Function({
      CartCheckoutSelection? selection,
      CheckoutAddress? address,
    });

final cartCheckoutRepositoryFactoryProvider =
    Provider<CartCheckoutRepositoryFactory>((ref) {
      final client = ref.watch(apiClientProvider);
      final contract = ref.watch(_cartCheckoutContractProvider);
      return ({selection, address}) =>
          CartCheckoutRepositoryImpl(client, contract, selection, address);
    });
