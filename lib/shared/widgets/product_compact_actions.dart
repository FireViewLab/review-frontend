import 'package:flutter/material.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';

class ProductCompactActions extends StatelessWidget {
  const ProductCompactActions({
    super.key,
    required this.wished,
    required this.cartAdded,
    this.onWishlist,
    this.onCart,
    this.shopLabel,
    this.onVisitShop,
  });

  final bool wished;
  final bool cartAdded;
  final VoidCallback? onWishlist;
  final VoidCallback? onCart;
  final String? shopLabel;
  final VoidCallback? onVisitShop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const padding = EdgeInsets.all(8);
    return Row(
      children: [
        IconButton.outlined(
          isSelected: wished,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          onPressed: onWishlist,
          tooltip: wished ? l10n.externalWishRemove : l10n.externalWishAdd,
          icon: Icon(wished ? Icons.favorite : Icons.favorite_border),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: FilledButton(
            style: FilledButton.styleFrom(padding: padding),
            onPressed: onCart,
            child: Text(
              cartAdded ? l10n.externalCartAdded : l10n.externalCartAdd,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        if (shopLabel != null) ...[
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(padding: padding),
              onPressed: onVisitShop,
              child: Text(shopLabel!, textAlign: TextAlign.center),
            ),
          ),
        ],
      ],
    );
  }
}
