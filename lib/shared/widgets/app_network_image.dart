import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/core/platform/web_image_element.dart';
import 'package:re_view_front/core/utils/product_image_urls.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    required this.url,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.placeholderIcon = Icons.image_outlined,
    this.iconSize = 28.0,
    this.borderRadius,
    this.thumbnailWidth,
    this.intrinsicHeight = false,
    super.key,
  });

  final String url;
  final bool intrinsicHeight;

  /// 목록 카드처럼 작게 보이는 곳에서 받을 이미지 가로 픽셀. 지정하면 쇼핑몰 CDN의
  /// 축소 주소를 먼저 받고, 실패하면 원본 [url]로 다시 시도한다.
  final int? thumbnailWidth;
  final BoxFit fit;
  final Alignment alignment;
  final IconData placeholderIcon;
  final double iconSize;
  final BorderRadius? borderRadius;

  String get _objectFit => switch (fit) {
    BoxFit.contain => 'contain',
    BoxFit.fill => 'fill',
    BoxFit.fitWidth => 'cover',
    BoxFit.fitHeight => 'contain',
    BoxFit.none => 'none',
    _ => 'cover',
  };

  String? get _cssBorderRadius {
    final radius = borderRadius;
    if (radius == null) return null;
    return '${radius.topLeft.x}px ${radius.topRight.x}px '
        '${radius.bottomRight.x}px ${radius.bottomLeft.x}px';
  }

  Widget _nativeImage(String src, Widget onError, {int? decodeWidth}) {
    return Image.network(
      src,
      cacheWidth: decodeWidth,
      fit: fit,
      alignment: alignment,
      loadingBuilder: (context, widget, loadingProgress) {
        if (loadingProgress == null) return widget;
        return intrinsicHeight
            ? const AspectRatio(aspectRatio: 1, child: _Shimmer())
            : const _Shimmer();
      },
      errorBuilder: (context, error, stackTrace) => intrinsicHeight
          ? AspectRatio(aspectRatio: 1, child: onError)
          : onError,
    );
  }

  /// 표시 영역의 긴 변 × 화면 배율(100px 단위 올림). 크기를 모르면 원본대로 디코딩한다.
  /// cover로 채울 때 잘리지 않도록 너비가 아니라 긴 변을 기준으로 한다.
  static int? _decodeWidth(BuildContext context, BoxConstraints constraints) {
    final side = [constraints.maxWidth, constraints.maxHeight]
        .where((v) => v.isFinite && v > 0)
        .fold<double>(0, (a, b) => a > b ? a : b);
    if (side <= 0) return null;
    final pixels = side * MediaQuery.devicePixelRatioOf(context);
    return ((pixels / 100).ceil() * 100).clamp(100, 2400);
  }

  @override
  Widget build(BuildContext context) {
    Widget child;
    final usePlaceholder = AppNetworkImagePlaceholderScope.maybeOf(context);

    if (url.isEmpty || usePlaceholder) {
      final placeholder = _Placeholder(
        icon: placeholderIcon,
        iconSize: iconSize,
      );
      child = intrinsicHeight
          ? AspectRatio(aspectRatio: 1, child: placeholder)
          : placeholder;
    } else if (kIsWeb) {
      // HtmlElementView로 <img> 태그 직접 렌더링 → 외부 CDN 이미지 CORS 우회
      final width = thumbnailWidth;
      child = _WebImage(
        url: url,
        thumbnailUrl: width == null
            ? null
            : productThumbnailUrl(url, width: width),
        objectFit: _objectFit,
        intrinsicHeight: intrinsicHeight,
        cssBorderRadius: _cssBorderRadius,
        placeholder: _Placeholder(icon: placeholderIcon, iconSize: iconSize),
      );
    } else {
      final width = thumbnailWidth;
      final thumbnailUrl = width == null
          ? null
          : productThumbnailUrl(url, width: width);
      final placeholder = _Placeholder(
        icon: placeholderIcon,
        iconSize: iconSize,
      );
      // 원본이 큰 이미지도 표시 크기만큼만 디코딩해 메모리와 디코딩 시간을 줄인다.
      child = LayoutBuilder(
        builder: (context, constraints) {
          final decodeWidth = _decodeWidth(context, constraints);
          final original = _nativeImage(
            url,
            placeholder,
            decodeWidth: decodeWidth,
          );
          // 축소 주소가 실패하면 원본으로 한 번 더 받는다.
          return thumbnailUrl == null || thumbnailUrl == url
              ? original
              : _nativeImage(thumbnailUrl, original, decodeWidth: decodeWidth);
        },
      );
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }
}

/// 웹 `<img>` 렌더링. 받는 동안에는 배경색을 깔고, 실패하면 [placeholder]로 바꾼다.
class _WebImage extends StatefulWidget {
  const _WebImage({
    required this.url,
    required this.objectFit,
    required this.placeholder,
    this.thumbnailUrl,
    this.cssBorderRadius,
    this.intrinsicHeight = false,
  });

  final String url;
  final String? thumbnailUrl;
  final String objectFit;
  final String? cssBorderRadius;
  final bool intrinsicHeight;
  final Widget placeholder;

  @override
  State<_WebImage> createState() => _WebImageState();
}

enum _WebImageSource { thumbnail, original, placeholder }

class _WebImageState extends State<_WebImage> {
  double? _aspectRatio;
  late _WebImageSource _source = _initialSource;
  // A URL can reappear after a swap, so each display attempt gets a new key.
  Object _attempt = Object();
  Object? _activeInstance;

  _WebImageSource get _initialSource =>
      widget.thumbnailUrl != null && widget.thumbnailUrl != widget.url
      ? _WebImageSource.thumbnail
      : _WebImageSource.original;

  @override
  void didUpdateWidget(_WebImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final urlsChanged =
        oldWidget.url != widget.url ||
        oldWidget.thumbnailUrl != widget.thumbnailUrl;
    if (urlsChanged) _source = _initialSource;
    if (urlsChanged || oldWidget.intrinsicHeight != widget.intrinsicHeight) {
      _invalidateAttempt();
    }
  }

  void _invalidateAttempt() {
    _attempt = Object();
    _activeInstance = null;
    _aspectRatio = null;
  }

  bool _isCurrent(Object attempt, Object instance) =>
      mounted &&
      identical(_attempt, attempt) &&
      identical(_activeInstance, instance);

  @override
  Widget build(BuildContext context) {
    if (_source == _WebImageSource.placeholder) {
      return _withAspectRatio(widget.placeholder);
    }
    final useThumbnail = _source == _WebImageSource.thumbnail;
    final loadedUrl = useThumbnail ? widget.thumbnailUrl! : widget.url;
    final attempt = _attempt;
    final intrinsicHeight = widget.intrinsicHeight;
    final objectFit = widget.objectFit;
    final borderRadius = widget.cssBorderRadius;
    return _withAspectRatio(
      ClipRect(
        child: ColoredBox(
          color: AppColors.surfaceMuted,
          child: HtmlElementView.fromTagName(
            // Images are display content; Flutter owns card/chat/zoom input.
            hitTestBehavior: PlatformViewHitTestBehavior.transparent,
            key: ObjectKey(attempt),
            tagName: 'div',
            onElementCreated: (element) {
              if (!mounted || !identical(_attempt, attempt)) return;
              final instance = _activeInstance = Object();
              configureWebImageElement(
                element,
                url: loadedUrl,
                objectFit: objectFit,
                objectPosition: intrinsicHeight ? 'center top' : 'center',
                onLoad: intrinsicHeight
                    ? (width, height) {
                        if (!_isCurrent(attempt, instance) ||
                            width <= 0 ||
                            height <= 0) {
                          return;
                        }
                        final ratio = width / height;
                        if (_aspectRatio != ratio) {
                          setState(() => _aspectRatio = ratio);
                        }
                      }
                    : null,
                borderRadius: borderRadius,
                onError: () {
                  if (!_isCurrent(attempt, instance)) return;
                  setState(() {
                    _invalidateAttempt();
                    _source = useThumbnail
                        ? _WebImageSource.original
                        : _WebImageSource.placeholder;
                  });
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _withAspectRatio(Widget child) => widget.intrinsicHeight
      ? AspectRatio(aspectRatio: _aspectRatio ?? 1, child: child)
      : child;
}

class AppNetworkImagePlaceholderScope extends InheritedWidget {
  const AppNetworkImagePlaceholderScope({required super.child, super.key});

  static bool maybeOf(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<
              AppNetworkImagePlaceholderScope
            >() !=
        null;
  }

  @override
  bool updateShouldNotify(AppNetworkImagePlaceholderScope oldWidget) => false;
}

class _Shimmer extends StatefulWidget {
  const _Shimmer();

  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) => ColoredBox(
        color: Color.lerp(
          AppColors.surfaceMuted,
          const Color(0xFFE2E8F0),
          _animation.value,
        )!,
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.icon, required this.iconSize});

  final IconData icon;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceMuted,
      child: Center(
        child: Icon(icon, size: iconSize, color: AppColors.textTertiary),
      ),
    );
  }
}
