import 'package:re_view_front/l10n/generated/app_localizations.dart';
// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:shimmer/shimmer.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/app/theme/app_text_styles.dart';
import 'package:re_view_front/features/product_detail/domain/entities/product_analysis_result.dart';
import 'package:re_view_front/features/product_detail/presentation/formatters/analysis_trend_period.dart';
import 'package:re_view_front/features/product_detail/presentation/widgets/analysis_report/analysis_report_trend_chart.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Trend Section
// ─────────────────────────────────────────────────────────────────────────────

class AnalysisReportTrendSection extends StatefulWidget {
  const AnalysisReportTrendSection({
    required this.trend,
    required this.isAnalyzing,
  });
  final List<AnalysisTrendPoint> trend;
  final bool isAnalyzing;

  @override
  State<AnalysisReportTrendSection> createState() =>
      AnalysisReportTrendSectionState();
}

class AnalysisReportTrendSectionState
    extends State<AnalysisReportTrendSection> {
  int _selectedDays = 30;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final points = filterAnalysisTrendByPeriod(
      widget.trend,
      now: now,
      days: _selectedDays,
    );
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.large,
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.detailTrend,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.detailTrendDescription,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: AppFontSize.labelSmall,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: AppSpacing.xxs,
                  runSpacing: AppSpacing.xxs,
                  children: [
                    for (final days in const [7, 30, 90])
                      ChoiceChip(
                        label: Text(l10n.adminPeriodDays(days)),
                        selected: _selectedDays == days,
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedDays = days);
                        },
                        showCheckmark: false,
                        backgroundColor: AppColors.surfaceMuted,
                        selectedColor: AppColors.primary,
                        labelStyle: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(
                              color: _selectedDays == days
                                  ? AppColors.onPrimary
                                  : AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                        side: WidgetStateBorderSide.resolveWith(
                          (states) => states.contains(WidgetState.focused)
                              ? const BorderSide(
                                  color: AppColors.primaryDark,
                                  width: 2,
                                )
                              : BorderSide(
                                  color: _selectedDays == days
                                      ? AppColors.primary
                                      : AppColors.borderStrong,
                                ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            // Chart area
            if (widget.isAnalyzing && widget.trend.isEmpty)
              Shimmer.fromColors(
                enabled: !MediaQuery.disableAnimationsOf(context),
                baseColor: AppColors.border,
                highlightColor: const Color(0xFFF9FAFB),
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                ),
              )
            else if (points.isEmpty)
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(color: AppColors.border),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.show_chart,
                        size: 36,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.detailTrendEmptyPeriod,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (points.length == 1)
              _SingleTrendObservation(observation: points.single)
            else ...[
              SizedBox(
                height: 200,
                child: AnalysisReportTrendChart(points: points, today: now),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.xs,
                children: [
                  AnalysisReportLegendDot(
                    color: AppColors.primary,
                    label: l10n.detailAverageRti,
                  ),
                  AnalysisReportLegendDash(
                    color: const Color(0xFFF97316),
                    label: l10n.detailRiskyReviewRatio,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              _TrendDataDetails(points: points),
            ],
          ],
        ),
      ),
    );
  }
}

class _SingleTrendObservation extends StatelessWidget {
  const _SingleTrendObservation({required this.observation});

  final DatedAnalysisTrendPoint observation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = DateFormat.yMMMd(
      l10n.localeName,
    ).format(observation.localDate);
    final point = observation.point;
    final ratio = _trendPercentFormat(l10n).format(point.riskyReviewRatio);

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Column(
          children: [
            Text(date, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.xs),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.circle, size: 8, color: AppColors.primary),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(l10n.detailTrendSingleScore(point.averageRti)),
                ),
              ],
            ),
            Text(
              l10n.detailTrendRiskyRatioValue(ratio),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

NumberFormat _trendPercentFormat(AppLocalizations l10n) =>
    NumberFormat.percentPattern(l10n.localeName)..maximumFractionDigits = 1;

class _TrendDataDetails extends StatelessWidget {
  const _TrendDataDetails({required this.points});

  final List<DatedAnalysisTrendPoint> points;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dates = DateFormat.yMMMd(l10n.localeName);
    final percentages = _trendPercentFormat(l10n);
    final dateStyle = Theme.of(
      context,
    ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700);

    return Material(
      type: MaterialType.transparency,
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Text(l10n.detailTrendData),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final observation in points)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              child: MergeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dates.format(observation.localDate), style: dateStyle),
                    Text(
                      l10n.detailTrendSingleScore(observation.point.averageRti),
                    ),
                    Text(
                      l10n.detailTrendRiskyRatioValue(
                        percentages.format(observation.point.riskyReviewRatio),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AnalysisReportLegendDot extends StatelessWidget {
  const AnalysisReportLegendDot({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 24, height: 3, color: color),
        const SizedBox(width: AppSpacing.xxs),
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              fontSize: AppFontSize.labelSmall,
            ),
          ),
        ),
      ],
    );
  }
}

class AnalysisReportLegendDash extends StatelessWidget {
  const AnalysisReportLegendDash({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            3,
            (i) => Container(
              width: 6,
              height: 2,
              margin: const EdgeInsets.only(right: 2),
              color: color,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xxs),
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              fontSize: AppFontSize.labelSmall,
            ),
          ),
        ),
      ],
    );
  }
}
