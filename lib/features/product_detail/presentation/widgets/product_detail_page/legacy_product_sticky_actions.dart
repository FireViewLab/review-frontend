import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:re_view_front/app/router/route_paths.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/core/providers/core_providers.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/cart/presentation/providers/cart_providers.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_detail.dart';
import 'package:re_view_front/features/wishlist/presentation/providers/wishlist_providers.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/presentation/bottom_action_bar_height.dart';
import 'package:re_view_front/shared/presentation/purchase_link.dart';
import 'package:re_view_front/shared/widgets/product_compact_actions.dart';

class LegacyProductStickyActions extends ConsumerStatefulWidget {
  const LegacyProductStickyActions({super.key, required this.detail});

  final ProductDetail detail;

  @override
  ConsumerState<LegacyProductStickyActions> createState() =>
      _LegacyProductStickyActionsState();
}

class _LegacyProductStickyActionsState
    extends ConsumerState<LegacyProductStickyActions> {
  final _barKey = GlobalKey();
  BottomActionBarHeight? _height;
  bool _measurementScheduled = false;
  bool _busy = false;

  void _scheduleMeasurement() {
    if (_measurementScheduled) return;
    _measurementScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measurementScheduled = false;
      if (!mounted) return;
      final bar = _barKey.currentContext?.findRenderObject();
      if (bar is RenderBox && bar.hasSize) {
        // The floating chat launcher accounts for the system inset separately.
        final inset = MediaQuery.paddingOf(context).bottom;
        _height?.update((bar.size.height - inset).clamp(0, double.infinity));
      }
    });
  }

  @override
  void dispose() {
    final height = _height;
    WidgetsBinding.instance.addPostFrameCallback((_) => height?.update(0));
    super.dispose();
  }

  Future<void> _act({required bool wishlist}) async {
    if (_busy) return;
    final session = ref.read(authSessionProvider);
    final detail = widget.detail;
    if (!session.isLoggedIn) {
      final from = Uri.encodeComponent(detail.detailPath);
      context.go('${RoutePaths.login}?from=$from');
      return;
    }

    setState(() => _busy = true);
    String? message;
    try {
      if (wishlist) {
        final error = await ref
            .read(wishlistButtonProvider(detail.id).notifier)
            .toggle();
        if (mounted && error != null) {
          message = AppLocalizations.of(context).externalFailed;
        }
      } else {
        final result = await ref
            .read(cartButtonProvider(detail.id).notifier)
            .add();
        if (mounted && result != null) {
          final l10n = AppLocalizations.of(context);
          message = result is Success<void>
              ? l10n.externalSuccess
              : l10n.externalFailed;
        }
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }

    if (mounted &&
        message != null &&
        ref.read(authSessionProvider) == session) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = widget.detail;
    final heightProvider = bottomActionBarHeightProvider(detail.detailPath);
    ref.listen(heightProvider, (_, _) {});
    _height = ref.read(heightProvider.notifier);
    _scheduleMeasurement();

    final wishlist = ref.watch(wishlistButtonProvider(detail.id));
    final cart = ref.watch(cartButtonProvider(detail.id));
    final cartAdded = cart.value ?? false;
    final shopUri = _lowestPurchaseLink(detail.priceComparisons);
    final l10n = AppLocalizations.of(context);

    return NotificationListener<SizeChangedLayoutNotification>(
      onNotification: (_) {
        _scheduleMeasurement();
        return false;
      },
      child: SizeChangedLayoutNotifier(
        key: _barKey,
        child: Material(
          color: AppColors.surface,
          elevation: 8,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: ProductCompactActions(
                wished: wishlist.value ?? false,
                cartAdded: cartAdded,
                onWishlist: _busy || wishlist.isLoading
                    ? null
                    : () => _act(wishlist: true),
                onCart: _busy || cart.isLoading || cartAdded
                    ? null
                    : () => _act(wishlist: false),
                shopLabel: shopUri == null
                    ? l10n.detailPurchaseLinkUnavailable
                    : l10n.extProductVisitShopGeneric,
                onVisitShop: shopUri == null
                    ? null
                    : () => openPurchaseLink(context, shopUri),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Uri? _lowestPurchaseLink(List<PriceComparison> comparisons) {
  Uri? selected;
  int? lowestPrice;
  for (final offer in comparisons) {
    if (lowestPrice != null && offer.price >= lowestPrice) continue;
    final uri = purchaseLinkUri(offer.url);
    if (uri == null) continue;
    lowestPrice = offer.price;
    selected = uri;
  }
  return selected;
}
