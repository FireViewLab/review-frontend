import 'package:re_view_front/features/external_product/domain/entities/external_product.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/features/external_product/domain/entities/external_product_ref.dart';
import 'package:re_view_front/features/external_product/presentation/view_models/external_actions_view_model.dart';
import 'package:re_view_front/features/external_product/presentation/widgets/external_action_notice.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/product_compact_actions.dart';

VoidCallback? externalProductShopAction(ExternalProduct product) {
  final url = Uri.tryParse(product.url ?? '');
  if (url == null ||
      !['https', 'http'].contains(url.scheme) ||
      url.host.isEmpty) {
    return null;
  }
  return () => launchUrl(url, mode: LaunchMode.externalApplication);
}

class ExternalProductActionBar extends StatelessWidget {
  const ExternalProductActionBar({
    super.key,
    required this.product,
    this.springProductId,
    this.compact = false,
    this.onVisitShop,
  });
  final ExternalProductRef product;
  final int? springProductId;
  final bool compact;
  final VoidCallback? onVisitShop;
  @override
  Widget build(BuildContext context) => _ExternalProductActionBar(
    key: ValueKey((product, springProductId)),
    product: product,
    springProductId: springProductId,
    compact: compact,
    onVisitShop: onVisitShop,
  );
}

class _ExternalProductActionBar extends ConsumerWidget {
  const _ExternalProductActionBar({
    super.key,
    required this.product,
    this.springProductId,
    this.compact = false,
    this.onVisitShop,
  });
  final ExternalProductRef product;
  final int? springProductId;
  final bool compact;
  final VoidCallback? onVisitShop;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = externalActionsProvider((
      product: product,
      springProductId: springProductId,
    ));
    final state = ref.watch(provider);
    final l = AppLocalizations.of(context);
    Future<void> act(bool wishlist) async {
      if (!ref.read(isLoggedInProvider)) {
        context.go('/login?from=${Uri.encodeComponent(product.routePath)}');
        return;
      }
      final session = ref.read(authSessionProvider);
      final result = await ref.read(provider.notifier).act(wishlist: wishlist);
      if (!context.mounted ||
          !ref.read(provider.exists) ||
          result == null ||
          ref.read(authSessionProvider) != session) {
        return;
      }
      if (!ref.read(isLoggedInProvider)) {
        context.go('/login?from=${Uri.encodeComponent(product.routePath)}');
        return;
      }
      showExternalActionResult(context, product, result);
    }

    if (compact) {
      return ProductCompactActions(
        wished: state.wished,
        cartAdded: state.cartAdded,
        onWishlist: state.busy || state.initializing ? null : () => act(true),
        onCart: state.busy || state.initializing || state.cartAdded
            ? null
            : () => act(false),
        shopLabel: onVisitShop == null ? null : l.extProductVisitShopGeneric,
        onVisitShop: onVisitShop,
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: state.busy || state.initializing ? null : () => act(true),
          icon: Icon(state.wished ? Icons.favorite : Icons.favorite_border),
          label: Text(state.wished ? l.externalWishRemove : l.externalWishAdd),
        ),
        FilledButton.icon(
          onPressed: state.busy || state.initializing || state.cartAdded
              ? null
              : () => act(false),
          icon: const Icon(Icons.shopping_cart_outlined),
          label: Text(
            state.cartAdded ? l.externalCartAdded : l.externalCartAdd,
          ),
        ),
      ],
    );
  }
}
