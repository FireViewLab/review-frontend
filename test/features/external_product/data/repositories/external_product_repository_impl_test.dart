import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/network/api_response.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/external_product/data/datasources/external_product_remote_data_source.dart';
import 'package:re_view_front/features/external_product/data/repositories/external_product_repository_impl.dart';
import 'package:re_view_front/features/external_product/domain/entities/external_product.dart';
import 'package:re_view_front/features/external_product/domain/entities/external_product_ref.dart';

class _MockDataSource extends Mock implements ExternalProductRemoteDataSource {}

void main() {
  group(ExternalProductRepositoryImpl, () {
    late _MockDataSource source;
    late ExternalProductRepositoryImpl repository;
    const product = ExternalProductRef(platform: 'naver', productId: '12');

    setUp(() {
      source = _MockDataSource();
      repository = ExternalProductRepositoryImpl(source);
    });

    for (final (status, kind, code) in [
      (401, FailureKind.unauthorized, 'UNAUTHORIZED'),
      (403, FailureKind.forbidden, 'FORBIDDEN'),
      (429, FailureKind.rateLimited, 'RATE_LIMITED'),
    ]) {
      test('preserves HTTP $status and server details', () async {
        final request = RequestOptions(path: product.routePath);
        final error = DioException.badResponse(
          requestOptions: request,
          statusCode: status,
          response: Response(
            requestOptions: request,
            statusCode: status,
            data: {'message': 'Server message', 'errorCode': code},
          ),
        );
        when(() => source.getProduct(product)).thenThrow(error);

        final result = await repository.getProduct(product);
        expect(result, isA<FailureResult<ExternalProductSnapshot>>());
        final failure =
            (result as FailureResult<ExternalProductSnapshot>).failure;
        expect(failure.kind, kind);
        expect(failure.statusCode, status);
        expect(failure.code, code);
        expect(failure.serverMessage, 'Server message');
        expect(failure.cause, same(error));
      });
    }

    test(
      'distinguishes a cancelled job request from an invalid response',
      () async {
        final request = RequestOptions(path: '/jobs/1');
        final cancelled = DioException(
          requestOptions: request,
          type: DioExceptionType.cancel,
        );
        final parsing = DioException(
          requestOptions: request,
          error: const FormatException('Invalid JSON'),
        );
        for (final (error, kind) in [
          (cancelled, FailureKind.cancelled),
          (parsing, FailureKind.badResponse),
          (const FormatException('Invalid job'), FailureKind.badResponse),
        ]) {
          when(() => source.getJob(1)).thenThrow(error);
          final result = await repository.getJob(1);
          expect(result, isA<FailureResult<CollectionJob>>());
          final failure = (result as FailureResult<CollectionJob>).failure;
          expect(failure.kind, kind);
          expect(failure.cause, same(error));
        }
      },
    );

    test(
      'preserves server details from an unsuccessful API envelope',
      () async {
        const error = ApiResponseException(
          message: 'Job expired',
          code: 'EXPIRED',
        );
        when(() => source.getJob(1)).thenThrow(error);

        final result = await repository.getJob(1);
        expect(result, isA<FailureResult<CollectionJob>>());
        final failure = (result as FailureResult<CollectionJob>).failure;
        expect(failure.kind, FailureKind.badResponse);
        expect(failure.code, 'EXPIRED');
        expect(failure.serverMessage, 'Job expired');
      },
    );
  });
}
