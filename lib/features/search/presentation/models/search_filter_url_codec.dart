import 'package:re_view_front/features/search/domain/entities/search_result_product.dart';
import 'package:re_view_front/features/search/presentation/models/search_filter_options.dart';
import 'package:re_view_front/features/search/presentation/models/search_view_mode.dart';
import 'package:re_view_front/features/search/presentation/view_models/search_results_state.dart';

/// Query keys owned by the search filters.
const searchFilterQueryKeys = {
  'order',
  'page',
  'size',
  'view',
  'min',
  'max',
  'price',
  'rti',
  'mall',
  'qf',
  'cat',
  'review',
  'attr',
};

typedef SearchUrlFacets = ({
  String? brand,
  String quickFilter,
  Set<String> categories,
});

typedef SearchUrlFilters = ({
  SearchSortOption sort,
  int page,
  int pageSize,
  SearchViewMode viewMode,
  Set<String> priceRanges,
  (int?, int?) priceBounds,
  double? minimumRti,
  SearchUrlFacets facets,
  Set<String> reviewConditions,
  Set<String> attributes,
});

abstract final class SearchFilterUrlCodec {
  static const _separator = '|';
  static const _defaultQuickFilter = '전체';

  static SearchSortOption supportedSort(SearchSortOption? option) =>
      option == SearchSortOption.sales || option == SearchSortOption.newest
      ? SearchSortOption.accuracy
      : option ?? SearchSortOption.accuracy;

  static Map<String, String> pickFilters(Map<String, String> params) => {
    for (final entry in params.entries)
      if (searchFilterQueryKeys.contains(entry.key)) entry.key: entry.value,
  };

  static SearchUrlFilters decode(
    Map<String, String> params, {
    SearchSortOption? initialSort,
  }) {
    final order = SearchSortOption.values
        .where((option) => option.name == params['order'])
        .firstOrNull;
    final size = int.tryParse(params['size'] ?? '') ?? defaultSearchPageSize;
    final price = _split(
      params['price'],
    ).where(searchPriceRanges.containsKey).firstOrNull;
    final rti = int.tryParse(params['rti'] ?? '');
    final brand = params['mall'];

    return (
      sort: supportedSort(order ?? initialSort),
      page: _positiveInt(params['page']) ?? 1,
      pageSize: searchPageSizes.contains(size) ? size : defaultSearchPageSize,
      viewMode: params['view'] == SearchViewMode.list.name
          ? SearchViewMode.list
          : SearchViewMode.grid,
      priceRanges: {?price},
      priceBounds:
          searchPriceRanges[price] ??
          normalizePriceBounds(params['min'], params['max']),
      minimumRti: rti?.clamp(0, 100).toDouble(),
      facets: (
        brand: brand == null || brand.isEmpty ? null : brand,
        quickFilter: params['qf'] ?? _defaultQuickFilter,
        categories: _split(params['cat']),
      ),
      reviewConditions: _split(
        params['review'],
      ).where(searchReviewConditions.contains).toSet(),
      attributes: _split(
        params['attr'],
      ).where(searchAttributeFilters.contains).toSet(),
    );
  }

  static Map<String, String> encode(
    SearchUrlFilters filters, {
    SearchSortOption? initialSort,
  }) {
    final (min, max) = filters.priceBounds;
    final facets = filters.facets;
    return {
      if (filters.sort != supportedSort(initialSort))
        'order': filters.sort.name,
      if (filters.page != 1) 'page': '${filters.page}',
      if (filters.pageSize != defaultSearchPageSize)
        'size': '${filters.pageSize}',
      if (filters.viewMode != SearchViewMode.grid)
        'view': filters.viewMode.name,
      if (filters.priceRanges.isNotEmpty)
        'price': _join(filters.priceRanges)
      else ...{
        'min': ?min?.toString(),
        'max': ?max?.toString(),
      },
      'rti': ?filters.minimumRti?.round().toString(),
      'mall': ?facets.brand,
      if (facets.quickFilter != _defaultQuickFilter) 'qf': facets.quickFilter,
      if (facets.categories.isNotEmpty) 'cat': _join(facets.categories),
      if (filters.reviewConditions.isNotEmpty)
        'review': _join(filters.reviewConditions),
      if (filters.attributes.isNotEmpty) 'attr': _join(filters.attributes),
    };
  }

  static Uri replaceFilters(Uri location, Map<String, String> filters) => Uri(
    path: location.path,
    queryParameters: {
      for (final entry in location.queryParameters.entries)
        if (!searchFilterQueryKeys.contains(entry.key)) entry.key: entry.value,
      ...filters,
    },
  );

  static bool needsFacetValidation(SearchUrlFacets facets) =>
      facets.brand != null ||
      facets.quickFilter != _defaultQuickFilter ||
      facets.categories.isNotEmpty;

  static SearchUrlFacets validateFacets(
    SearchUrlFacets facets, {
    required Iterable<String> quickFilters,
    required Set<String> categories,
    required Iterable<String?> platforms,
  }) {
    final brand = normalizeSearchPlatform(facets.brand);
    return (
      brand: brand != null && platforms.contains(brand) ? brand : null,
      quickFilter: quickFilters.contains(facets.quickFilter)
          ? facets.quickFilter
          : _defaultQuickFilter,
      categories: facets.categories.intersection(categories),
    );
  }

  static (int?, int?) normalizePriceBounds(String? min, String? max) {
    final lower = _parsePrice(min);
    final upper = _parsePrice(max);
    if (lower != null && upper != null && lower > upper) return (upper, lower);
    return (lower, upper);
  }

  static Set<String> _split(String? value) => value == null || value.isEmpty
      ? <String>{}
      : value.split(_separator).where((entry) => entry.isNotEmpty).toSet();

  static String _join(Set<String> values) =>
      (values.toList()..sort()).join(_separator);

  static int? _positiveInt(String? value) {
    final parsed = int.tryParse(value ?? '');
    return parsed != null && parsed > 0 ? parsed : null;
  }

  static int? _parsePrice(String? value) {
    final parsed = int.tryParse(value?.replaceAll(',', '').trim() ?? '');
    return parsed != null && parsed >= 0 ? parsed : null;
  }
}
