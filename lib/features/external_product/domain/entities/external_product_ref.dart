import 'package:re_view_front/core/contracts/product_summary.dart'
    show ProductSummary;

export 'package:re_view_front/core/contracts/product_summary.dart'
    show ExternalProductRef;
export 'product_summary.dart';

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
