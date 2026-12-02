import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/features/admin/presentation/widgets/admin_page_scaffold.dart';
import 'package:re_view_front/features/banners/domain/entities/managed_banner.dart';
import 'package:re_view_front/features/banners/presentation/providers/banner_providers.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/widgets/app_network_image.dart';

class AdminBannersPage extends ConsumerStatefulWidget {
  const AdminBannersPage({super.key});
  @override
  ConsumerState<AdminBannersPage> createState() => _AdminBannersPageState();
}

class _AdminBannersPageState extends ConsumerState<AdminBannersPage> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _image = TextEditingController();
  final _mobileImage = TextEditingController();
  final _target = TextEditingController();
  final _order = TextEditingController(text: '0');
  String? _editingId;
  bool _active = false;
  BannerDraft? _preview;

  BannerDraft _draft() => BannerDraft(
    title: _title.text.trim(),
    imageUrl: _image.text.trim(),
    mobileImageUrl: _mobileImage.text.trim().isEmpty
        ? null
        : _mobileImage.text.trim(),
    targetUrl: _target.text.trim(),
    displayOrder: int.tryParse(_order.text) ?? -1,
    active: _active,
  );
  void _edit(ManagedBanner? banner) {
    setState(() {
      _editingId = banner?.id;
      _title.text = banner?.title ?? '';
      _image.text = banner?.imageUrl ?? '';
      _mobileImage.text = banner?.mobileImageUrl ?? '';
      _target.text = banner?.targetUrl ?? '';
      _order.text = '${banner?.displayOrder ?? 0}';
      _active = banner?.active ?? false;
      _preview = null;
    });
    _form.currentState?.reset();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final result = await ref
        .read(adminBannerViewModelProvider.notifier)
        .save(_draft(), id: _editingId);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    result.when(
      success: (saved) {
        _edit(saved);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.adminBannerSaved)));
      },
      failure: (f) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_failureMessage(f, l10n))));
      },
    );
  }

  @override
  void dispose() {
    for (final controller in [_title, _image, _mobileImage, _target, _order]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(adminBannerViewModelProvider);
    final contract = ref.watch(bannerApiContractProvider);
    final busy = state.loading || state.saving;
    final preview = _preview;
    return AdminPageScaffold(
      title: l10n.adminMenuBanners,
      subtitle: l10n.adminBannersSubtitle,
      scrollable: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (contract == null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l10n.adminBannerSetupNotice),
              ),
            ),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              OutlinedButton(
                onPressed: busy ? null : () => _edit(null),
                child: Text(l10n.adminBannerNew),
              ),
              OutlinedButton(
                onPressed: busy || contract == null
                    ? null
                    : () => ref
                          .read(adminBannerViewModelProvider.notifier)
                          .loadList(),
                child: Text(l10n.adminBannerRefreshList),
              ),
            ],
          ),
          if (state.loading) const LinearProgressIndicator(),
          if (state.failure != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                _failureMessage(state.failure!, l10n),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (!state.loading && state.failure == null && state.items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(l10n.adminBannersEmpty),
            ),
          for (final banner in state.items)
            Card(
              child: ListTile(
                title: Text(banner.title),
                subtitle: Text(
                  l10n.adminBannerListDetails(
                    banner.displayOrder,
                    banner.active
                        ? l10n.adminBannerActive
                        : l10n.adminBannerInactive,
                    banner.targetUrl,
                  ),
                ),
                isThreeLine: true,
                trailing: IconButton(
                  tooltip: l10n.adminBannerEdit,
                  onPressed: busy ? null : () => _edit(banner),
                  icon: const Icon(Icons.edit_outlined),
                ),
              ),
            ),
          const SizedBox(height: 20),
          Text(
            _editingId == null ? l10n.adminBannerCreate : l10n.adminBannerEdit,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _title,
                  enabled: !busy,
                  maxLength: 120,
                  decoration: InputDecoration(
                    labelText: l10n.adminBannerTitle,
                    errorMaxLines: 6,
                  ),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? l10n.adminBannerTitleRequired
                      : null,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    l10n.adminBannerTitleHint,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _image,
                  enabled: !busy,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: l10n.adminBannerImageUrl,
                    helperText: l10n.adminBannerImageHint,
                    helperMaxLines: 6,
                    errorMaxLines: 6,
                  ),
                  validator: (v) => BannerDraft.isImageUrl(v ?? '')
                      ? null
                      : l10n.adminBannerImageInvalid,
                ),
                if (contract?.supportsMobileImages == true) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _mobileImage,
                    enabled: !busy,
                    keyboardType: TextInputType.url,
                    decoration: InputDecoration(
                      labelText: l10n.adminBannerMobileImageUrl,
                      helperText: l10n.adminBannerMobileImageUrlHint,
                      helperMaxLines: 6,
                      errorMaxLines: 6,
                    ),
                    validator: (v) =>
                        v == null ||
                            v.trim().isEmpty ||
                            BannerDraft.isImageUrl(v)
                        ? null
                        : l10n.adminBannerMobileImageInvalid,
                  ),
                ],
                const SizedBox(height: 12),
                TextFormField(
                  controller: _target,
                  enabled: !busy,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: l10n.adminBannerTarget,
                    helperText: l10n.adminBannerTargetHint,
                    helperMaxLines: 6,
                    errorMaxLines: 6,
                  ),
                  validator: (v) => BannerDraft.isTargetUrl(v ?? '')
                      ? null
                      : l10n.adminBannerTargetInvalid,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _order,
                  enabled: !busy,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l10n.adminBannerDisplayOrder,
                    helperText: l10n.adminBannerDisplayOrderHint,
                    helperMaxLines: 6,
                    errorMaxLines: 6,
                  ),
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    return n != null && n >= 0 && n <= 2147483647
                        ? null
                        : l10n.adminBannerDisplayOrderInvalid;
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.adminBannerShowOnHome),
                  value: _active,
                  onChanged: busy
                      ? null
                      : (value) => setState(() => _active = value),
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: busy
                          ? null
                          : () {
                              if (_form.currentState!.validate()) {
                                setState(() => _preview = _draft());
                              }
                            },
                      child: Text(l10n.adminBannerPreview),
                    ),
                    FilledButton(
                      onPressed: busy || contract == null ? null : _save,
                      child: Text(
                        state.saving ? l10n.adminBannerSaving : l10n.actionSave,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (preview != null) ...[
            const SizedBox(height: 20),
            Text(preview.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            AspectRatio(
              aspectRatio: 1916 / 821,
              child: AppNetworkImage(
                url: preview.imageUrl,
                fit: BoxFit.contain,
              ),
            ),
            if (preview.mobileImageUrl != null)
              AspectRatio(
                aspectRatio: 1916 / 821,
                child: AppNetworkImage(
                  url: preview.mobileImageUrl!,
                  fit: BoxFit.contain,
                ),
              ),
            SelectableText(l10n.adminBannerPreviewTarget(preview.targetUrl)),
            Text(l10n.adminBannerPreviewHint),
          ],
        ],
      ),
    );
  }
}

String _failureMessage(Failure failure, AppLocalizations l10n) =>
    switch ((failure.code, failure.statusCode)) {
      ('BANNER_API_UNAVAILABLE', _) => l10n.adminBannerApiUnavailable,
      ('BANNER_BUSY', _) => l10n.adminBannerBusy,
      ('BANNER_VALIDATION', _) => l10n.adminBannerInvalid,
      ('BANNER_REQUEST_FAILED', 401) => l10n.homeLoginRequired,
      (null || 'BANNER_REQUEST_FAILED', 403) => l10n.adminBannerForbidden,
      ('BANNER_REQUEST_FAILED', _) => l10n.adminBannerRequestFailed,
      _ => failure.message,
    };
