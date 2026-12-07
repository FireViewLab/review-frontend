import 'package:re_view_front/core/analysis/analysis_display.dart';
import 'package:re_view_front/core/utils/product_image_urls.dart';

/// Known public product information, independent of collection readiness.
class ProductSummary {
  const ProductSummary({
    required this.product,
    this.springProductId,
    this.catalogAnalysis,
    this.observedAt,
    this.source = ProductSummarySource.list,
  });
  final ExternalProduct product;
  final ProductCatalogAnalysis? catalogAnalysis;
  final int? springProductId;
  final DateTime? observedAt;
  final ProductSummarySource source;

  bool matches(ExternalProductRef target) => product.ref == target;
  int? get verifiedNumericId {
    final id = springProductId;
    return id != null && id > 0 && id <= 9007199254740991 ? id : null;
  }
}

enum ProductSummarySource { list, previousDetail }

/// Aggregate supplied by the catalog API, independent of a v2 review page.
class ProductCatalogAnalysis {
  const ProductCatalogAnalysis({
    this.analysis,
    required this.averageRti,
    required this.observedAt,
    this.sampled,
    this.reviewCount,
    this.sourceReviewCount,
  });
  final AnalysisDisplay? analysis;
  AnalysisDisplay get analysisDisplay =>
      analysis ?? AnalysisDisplay(score: averageRti);
  final double? averageRti;
  final DateTime observedAt;
  final bool? sampled;
  final int? reviewCount;
  final int? sourceReviewCount;
  bool get isCurrent =>
      DateTime.now().difference(observedAt) < const Duration(minutes: 5);
}

/// Data 서버가 수집한 쇼핑몰 상품. 수집기가 채우지 못한 값은 null이다.
class ExternalProduct {
  const ExternalProduct({
    required this.ref,
    required this.name,
    this.url,
    this.brand,
    this.seller,
    this.price,
    this.thumbnailUrl,
    this.imageUrls = const [],
    this.description,
    this.detailImages = const [],
    this.category,
    this.reviewCount,
    this.rating,
    this.lastCollectedAt,
  });

  final ExternalProductRef ref;
  final String name;
  final String? url;
  final String? brand;
  final String? seller;
  final int? price;
  final String? thumbnailUrl;
  final List<String> imageUrls;
  final String? description;
  final List<String> detailImages;
  bool get hasDescription =>
      (description?.trim().isNotEmpty ?? false) || detailImages.isNotEmpty;
  List<String> get galleryImages =>
      productImageUrls(primary: thumbnailUrl, additional: imageUrls);
  final String? category;
  final int? reviewCount;

  /// 평균 별점. 쇼핑몰에 따라 수집되지 않는다.
  final double? rating;
  final DateTime? lastCollectedAt;
}

/// Data 서버가 수집한 쇼핑몰 상품을 가리키는 식별자.
///
/// 상품 번호만으로는 찾을 수 없고 쇼핑몰 이름과 함께 써야 한다.
class ExternalProductRef {
  const ExternalProductRef({required this.platform, required this.productId});

  /// Prefer explicit fields; split a compound ID only at its first separator.
  static ExternalProductRef? resolve({
    String? dataPlatform,
    String? dataProductId,
    String? externalId,
  }) {
    final platform = dataPlatform?.trim().toLowerCase();
    final id = dataProductId?.trim();
    if (platform != null &&
        platform.isNotEmpty &&
        id != null &&
        id.isNotEmpty) {
      return ExternalProductRef(platform: platform, productId: id);
    }
    final value = externalId?.trim();
    if (value == null) return null;
    final separator = value.indexOf('-');
    if (separator <= 0 || separator == value.length - 1) return null;
    return ExternalProductRef(
      platform: value.substring(0, separator).toLowerCase(),
      productId: value.substring(separator + 1),
    );
  }

  static ExternalProductRef? fromRoute(Uri uri) {
    final segments = uri.pathSegments;
    if (segments.length != 3 ||
        segments.first != 'product' ||
        segments[1].isEmpty ||
        segments[2].isEmpty) {
      return null;
    }
    return ExternalProductRef(
      platform: segments[1].toLowerCase(),
      productId: segments[2],
    );
  }

  /// 수집기 이름. 소문자다 (naver, kurly, oliveyoung …).
  final String platform;

  /// 쇼핑몰이 발급한 상품 번호. 숫자처럼 보여도 문자열로 다룬다.
  final String productId;

  /// 챗봇·신고 내역에서 쓰는 한 줄 식별자.
  String get externalId => '$platform-$productId';

  /// 앱 안에서 이 상품 화면으로 가는 경로.
  String get routePath =>
      '/product/${Uri.encodeComponent(platform)}/${Uri.encodeComponent(productId)}';

  @override
  bool operator ==(Object other) =>
      other is ExternalProductRef &&
      other.platform == platform &&
      other.productId == productId;

  @override
  int get hashCode => Object.hash(platform, productId);

  @override
  String toString() => externalId;
}

/// Product context carried alongside navigation; numeric IDs stay out of chat.
class ProductRouteContext {
  const ProductRouteContext({
    this.chatProductId,
    this.summary,
    this.viewAlreadyRecorded = false,
  });
  final String? chatProductId;
  final ProductSummary? summary;
  final bool viewAlreadyRecorded;
}
