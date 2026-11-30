import 'package:flutter/material.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

final _invalidUrlCharacters = RegExp(
  r'[\s\x00-\x1f\x7f\\]|%(?![0-9a-fA-F]{2})',
);
final _invalidHostCharacters = RegExp(r'[\s\x00-\x1f\x7f%/#?@<>^|\\]');

Uri? purchaseLinkUri(String? value) {
  final url = value?.trim();
  if (url == null || _invalidUrlCharacters.hasMatch(url)) return null;
  final uri = Uri.tryParse(url);
  if (uri == null ||
      (!uri.isScheme('http') && !uri.isScheme('https')) ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty) {
    return null;
  }

  try {
    if (uri.port < 0 ||
        uri.port > 65535 ||
        _invalidHostCharacters.hasMatch(Uri.decodeComponent(uri.host))) {
      return null;
    }
  } on FormatException {
    return null;
  }
  return uri;
}

Future<void> openPurchaseLink(BuildContext context, Uri uri) async {
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
  } catch (_) {
    // Launch errors and platform rejections use the same feedback.
  }
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  ScaffoldMessenger.maybeOf(
    context,
  )?.showSnackBar(SnackBar(content: Text(l10n.detailPurchaseLinkFailed)));
}
