import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/core/analysis/analysis_display.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:re_view_front/shared/presentation/analysis_formatters.dart';

enum RtiBadgeStyle { card, review, summary }

class RtiBadge extends StatelessWidget {
  const RtiBadge({
    super.key,
    required this.analysis,
    this.style = RtiBadgeStyle.card,
    this.color,
    this.legacyGrade,
    this.large = false,
    this.showChevron = false,
    this.onTap,
  });

  final AnalysisDisplay analysis;
  final RtiBadgeStyle style;
  final Color? color;
  final String? legacyGrade;
  final bool large;
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final score = analysis.score?.round();
    final badgeColor = color ?? analysis.color;
    final label = analysis.badgeText(
      context,
      legacyMissingLabel: l10n.externalUnanalyzed,
    );
    final card = style == RtiBadgeStyle.card;
    final summary = style == RtiBadgeStyle.summary;
    final muted = card && score == null;
    final foreground = muted ? AppColors.textTertiary : badgeColor;
    final textTheme = Theme.of(context).textTheme;

    if (summary && (analysis.isV2 || score == null)) {
      return _tappable(
        Text(label, style: analysis.isV2 ? TextStyle(color: badgeColor) : null),
      );
    }

    final grade = switch (style) {
      RtiBadgeStyle.card => null,
      RtiBadgeStyle.review =>
        score == null
            ? null
            : analysis.isV2
            ? analysis.gradeLabel(context)
            : legacyGrade,
      RtiBadgeStyle.summary => switch (score!) {
        >= 80 => l10n.detailTrustHigh,
        >= 60 => l10n.detailTrustMedium,
        _ => l10n.detailTrustLow,
      },
    };
    final (horizontal, vertical, iconSize, iconGap, textSize) = switch (style) {
      RtiBadgeStyle.card => (
        AppSpacing.xs,
        AppSpacing.xxs,
        14.0,
        AppSpacing.xxs,
        large ? 15.0 : AppFontSize.caption,
      ),
      RtiBadgeStyle.review => (
        7.0,
        3.0,
        11.0,
        3.0,
        large ? AppFontSize.bodyMedium : AppFontSize.labelSmall,
      ),
      RtiBadgeStyle.summary => (10.0, 5.0, 13.0, 5.0, AppFontSize.caption),
    };
    final gradeGap = summary ? 6.0 : 4.0;
    final badge = DecoratedBox(
      decoration: BoxDecoration(
        color: card
            ? AppColors.surface.withValues(alpha: 0.82)
            : badgeColor.withValues(alpha: 0.08),
        borderRadius: card ? AppRadius.small : BorderRadius.circular(100),
        border: Border.all(
          color: badgeColor.withValues(
            alpha: card ? 0.36 : (summary ? 0.35 : 0.3),
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              muted ? Icons.hourglass_empty : Icons.verified_user_outlined,
              color: foreground,
              size: iconSize,
            ),
            SizedBox(width: iconGap),
            Flexible(
              child: Wrap(
                spacing: gradeGap,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    label,
                    style:
                        (summary ? textTheme.labelMedium : textTheme.labelSmall)
                            ?.copyWith(
                              color: foreground,
                              fontWeight: FontWeight.w900,
                              fontSize: textSize,
                            ),
                  ),
                  if (grade != null && grade.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 1,
                          height: summary ? 11 : 9,
                          color: badgeColor.withValues(alpha: 0.3),
                        ),
                        SizedBox(width: gradeGap),
                        Flexible(
                          child: Text(
                            grade,
                            style: textTheme.labelSmall?.copyWith(
                              color: badgeColor,
                              fontSize: AppFontSize.labelSmall,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            if (showChevron) ...[
              const SizedBox(width: 2),
              Icon(Icons.chevron_right, size: 10, color: badgeColor),
            ],
          ],
        ),
      ),
    );
    final reasons = card
        ? analysis.localizedReasons(context)
        : const <String>[];
    return _tappable(
      reasons.isEmpty
          ? badge
          : Tooltip(message: reasons.join('\n'), child: badge),
    );
  }

  Widget _tappable(Widget child) =>
      onTap == null ? child : GestureDetector(onTap: onTap, child: child);
}

class RtiGradeBadge extends StatelessWidget {
  const RtiGradeBadge({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_user_outlined, size: 15, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
