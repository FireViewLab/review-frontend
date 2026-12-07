import 'package:re_view_front/core/contracts/product_summary.dart';

export 'package:re_view_front/core/contracts/product_summary.dart'
    show ProductCatalogAnalysis, ProductSummary, ProductSummarySource;

/// Public summaries only; no reviews, account data or persistent storage.
class ProductSummaryCache {
  static const _ttl = Duration(minutes: 5);
  static const _capacity = 32;
  final _entries = <ExternalProductRef, (ProductSummary, DateTime)>{};
  void remember(ProductSummary summary) {
    final now = DateTime.now();
    final observed = summary.observedAt;
    if (observed != null && now.difference(observed) >= _ttl) return;
    _entries.removeWhere((_, value) => now.difference(value.$2) >= _ttl);
    _entries.remove(summary.product.ref);
    _entries[summary.product.ref] = (summary, now);
    while (_entries.length > _capacity) {
      _entries.remove(_entries.keys.first);
    }
  }

  ProductSummary? get(ExternalProductRef target) {
    final entry = _entries[target];
    if (entry == null) return null;
    if (DateTime.now().difference(entry.$2) >= _ttl) {
      _entries.remove(target);
      return null;
    }
    return entry.$1;
  }
}
