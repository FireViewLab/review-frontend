import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/review_report/presentation/widgets/section_card.dart';
import 'package:re_view_front/features/review_report/presentation/widgets/trendy_dropdown.dart';

class DetailInputSection extends StatefulWidget {
  const DetailInputSection({
    super.key,
    required this.controller,
    required this.reportType,
    required this.disclosure,
    required this.onReportTypeChanged,
    required this.onDisclosureChanged,
    required this.attachments,
    required this.onAttachmentsChanged,
  });

  final TextEditingController controller;
  final String? reportType;
  final String? disclosure;
  final ValueChanged<String?> onReportTypeChanged;
  final ValueChanged<String?> onDisclosureChanged;
  final List<PlatformFile> attachments;
  final ValueChanged<List<PlatformFile>> onAttachmentsChanged;

  @override
  State<DetailInputSection> createState() => _DetailInputSectionState();
}

class _DetailInputSectionState extends State<DetailInputSection> {
  static const _maxFiles = 4;
  static const _maxBytes = 10 * 1024 * 1024;

  int _charCount = 0;

  @override
  void initState() {
    super.initState();
    _charCount = widget.controller.text.trim().length;
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    setState(() => _charCount = widget.controller.text.trim().length);
  }

  Future<void> _pickFiles() async {
    final l10n = AppLocalizations.of(context);
    final remaining = _maxFiles - widget.attachments.length;
    if (remaining <= 0) {
      _showSnack(l10n.reportMaxAttachments(_maxFiles));
      return;
    }

    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['png', 'jpg', 'jpeg', 'pdf'],
      allowMultiple: true,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    final added = <PlatformFile>[];
    for (final f in result.files) {
      if (added.length + widget.attachments.length >= _maxFiles) break;
      if (f.size > _maxBytes) {
        _showSnack(l10n.reportFileTooLarge(f.name, 10));
        continue;
      }
      final exists = widget.attachments.any(
        (e) => e.name == f.name && e.size == f.size,
      );
      if (!exists) added.add(f);
    }
    if (added.isEmpty) return;
    widget.onAttachmentsChanged([...widget.attachments, ...added]);
  }

  void _removeFile(int index) {
    final next = [...widget.attachments];
    next.removeAt(index);
    widget.onAttachmentsChanged(next);
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final isEnough = _charCount >= 20;
    final canAddMore = widget.attachments.length < _maxFiles;

    return SectionCard(
      title: AppLocalizations.of(context).reportDetailsTitle,
      description: AppLocalizations.of(context).reportDetailsDescription,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TrendyDropdown(
                  label: AppLocalizations.of(context).reportType,
                  value: widget.reportType,
                  items: const ['반복 문구', '계정 생성 직후', '유사 리뷰 군집', '기타'],
                  onChanged: widget.onReportTypeChanged,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: TrendyDropdown(
                  label: AppLocalizations.of(context).reportVisibility,
                  value: widget.disclosure,
                  items: const ['비공개', '나에게만 공개', '운영팀 공유'],
                  onChanged: widget.onDisclosureChanged,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppLocalizations.of(context).extNavDescription,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: widget.controller,
            maxLines: 5,
            validator: (v) {
              if (v == null || v.trim().length < 20) {
                return AppLocalizations.of(context).reportMinimumCharacters(20);
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context).reportDetailHint,
              hintStyle: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textTertiary),
              filled: true,
              fillColor: AppColors.background,
              border: OutlineInputBorder(
                borderRadius: AppRadius.small,
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadius.small,
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.small,
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  isEnough
                      ? AppLocalizations.of(
                          context,
                        ).reportMinimumCharactersHelp(20)
                      : AppLocalizations.of(
                          context,
                        ).reportMinimumCharacters(20),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isEnough ? AppColors.textTertiary : AppColors.error,
                  ),
                ),
              ),
              Text(
                AppLocalizations.of(context).reportCharacterCount(_charCount),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isEnough ? AppColors.primary : AppColors.textTertiary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Text(
                AppLocalizations.of(context).reportAttachments,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                AppLocalizations.of(context).reportOptional,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const Spacer(),
              Text(
                '${widget.attachments.length} / $_maxFiles',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          _AttachmentBox(onAttach: canAddMore ? _pickFiles : null),
          if (widget.attachments.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Column(
              children: [
                for (var i = 0; i < widget.attachments.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i == widget.attachments.length - 1
                          ? 0
                          : AppSpacing.xs,
                    ),
                    child: _AttachmentRow(
                      file: widget.attachments[i],
                      onRemove: () => _removeFile(i),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _AttachmentBox extends StatelessWidget {
  const _AttachmentBox({this.onAttach});

  final VoidCallback? onAttach;

  @override
  Widget build(BuildContext context) {
    final disabled = onAttach == null;
    return InkWell(
      onTap: onAttach,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppRadius.small,
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                Icons.upload_outlined,
                size: 18,
                color: disabled
                    ? AppColors.textTertiary
                    : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    disabled
                        ? AppLocalizations.of(context).reportAttachmentsFull
                        : AppLocalizations.of(context).reportAttachmentsHint,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: disabled
                          ? AppColors.textTertiary
                          : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    AppLocalizations.of(context).reportAttachmentLimits(10, 4),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textTertiary,
                      fontSize: AppFontSize.labelSmall,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            OutlinedButton(
              onPressed: onAttach,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderStrong),
                foregroundColor: AppColors.textPrimary,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                AppLocalizations.of(context).reportChooseFiles,
                style: TextStyle(
                  fontSize: AppFontSize.caption,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttachmentRow extends StatelessWidget {
  const _AttachmentRow({required this.file, required this.onRemove});

  final PlatformFile file;
  final VoidCallback onRemove;

  static String _formatSize(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    final kb = bytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(0)}KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(1)}MB';
  }

  IconData get _icon {
    final ext = file.extension?.toLowerCase();
    if (ext == 'pdf') return Icons.picture_as_pdf_outlined;
    return Icons.image_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.small,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(_icon, size: 18, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: AppFontSize.caption,
                  ),
                ),
                Text(
                  _formatSize(file.size),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textTertiary,
                    fontSize: AppFontSize.labelSmall,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: AppLocalizations.of(context).reportRemoveAttachment,
            onPressed: onRemove,
            icon: const Icon(Icons.close, size: 16),
            color: AppColors.textTertiary,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
        ],
      ),
    );
  }
}
