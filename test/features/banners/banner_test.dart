import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/banners/data/datasources/banner_remote_data_source.dart';
import 'package:re_view_front/features/banners/data/dtos/banner_dto.dart';
import 'package:re_view_front/features/banners/data/repositories/banner_repository_impl.dart';
import 'package:re_view_front/features/banners/domain/entities/managed_banner.dart';
import 'package:re_view_front/features/banners/domain/repositories/banner_repository.dart';
import 'package:re_view_front/features/banners/presentation/providers/banner_providers.dart';
import 'package:re_view_front/features/banners/presentation/view_models/admin_banner_view_model.dart';

class _MockSource extends Mock implements BannerRemoteDataSource {}

class _MockRepository extends Mock implements BannerRepository {}

void main() {
  const bannerJson = {
    'id': 7,
    'title': 'Announcement',
    'imageUrl': 'https://example.test/banner.webp',
    'mobileImageUrl': 'https://example.test/mobile.webp',
    'targetUrl': '/search',
    'displayOrder': 2,
    'active': true,
  };

  group(BannerDto, () {
    test('preserves the ID, mobile image and display settings', () {
      final banner = BannerDto.fromJson(bannerJson);
      expect(banner.id, '7');
      expect(banner.mobileImageUrl, bannerJson['mobileImageUrl']);
      expect(banner.targetUrl, '/search');
      expect(banner.displayOrder, 2);
      expect(banner.active, isTrue);
    });

    test('rejects insecure images and protocol-relative targets', () {
      for (final invalid in [
        {'imageUrl': 'http://example.test/banner.webp'},
        {'targetUrl': '//example.test/search'},
      ]) {
        expect(
          () => BannerDto.fromJson({...bannerJson, ...invalid}),
          throwsFormatException,
        );
      }
    });
  });

  group(BannerRepositoryImpl, () {
    test('reports an unavailable API when there is no contract', () async {
      final result = await const BannerRepositoryImpl(null).getPublicBanners();
      expect(
        result,
        isA<FailureResult<List<ManagedBanner>>>().having(
          (result) => result.failure.code,
          'failure code',
          'BANNER_API_UNAVAILABLE',
        ),
      );
    });

    test('maps an admin list denial to a forbidden failure', () async {
      final source = _MockSource();
      final request = RequestOptions(path: '/api/banners');
      when(() => source.list(admin: true)).thenThrow(
        DioException(
          requestOptions: request,
          response: Response(requestOptions: request, statusCode: 403),
          type: DioExceptionType.badResponse,
        ),
      );

      final result = await BannerRepositoryImpl(source).getAdminBanners();
      expect(
        result,
        isA<FailureResult<List<ManagedBanner>>>()
            .having(
              (result) => result.failure.kind,
              'kind',
              FailureKind.forbidden,
            )
            .having(
              (result) => result.failure.code,
              'code',
              'BANNER_REQUEST_FAILED',
            ),
      );
    });
  });

  group(AdminBannerViewModel, () {
    test('loads items and keeps them when a save fails', () async {
      final repository = _MockRepository();
      final loading = Completer<Result<List<ManagedBanner>>>();
      final saving = Completer<Result<ManagedBanner>>();
      final banner = BannerDto.fromJson(bannerJson);
      const draft = BannerDraft(
        title: 'Edited announcement',
        imageUrl: 'https://example.test/banner.webp',
        targetUrl: '/search',
        displayOrder: 2,
        active: true,
      );
      const failure = Failure(message: 'Unavailable');
      when(repository.getAdminBanners).thenAnswer((_) => loading.future);
      when(
        () => repository.save(draft, id: '7'),
      ).thenAnswer((_) => saving.future);
      final container = ProviderContainer.test(
        overrides: [
          isAdminProvider.overrideWithValue(true),
          bannerRepositoryProvider.overrideWithValue(repository),
        ],
      );
      final subscription = container.listen(
        adminBannerViewModelProvider,
        (_, _) {},
      );

      expect(subscription.read().loading, isTrue);
      loading.complete(Success([banner]));
      await Future<void>.delayed(Duration.zero);
      expect(subscription.read().loading, isFalse);
      expect(subscription.read().items, [banner]);

      final pending = container
          .read(adminBannerViewModelProvider.notifier)
          .save(draft, id: '7');
      expect(subscription.read().saving, isTrue);
      saving.complete(const FailureResult(failure));
      await pending;

      final state = subscription.read();
      expect(state.saving, isFalse);
      expect(state.items, [banner]);
      expect(state.failure, same(failure));
    });
  });
}
