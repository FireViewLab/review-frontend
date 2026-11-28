import 'package:re_view_front/core/analysis/analysis_display.dart';

/// Orders scored v2 items first, then scored legacy items, then unscored items.
/// Scores descend within each group and ties preserve the input order.
List<T> sortByAnalysisScore<T>(
  List<T> items,
  AnalysisDisplay Function(T) analysisOf,
) {
  final ranked =
      [
        for (final (index, item) in items.indexed)
          (index: index, item: item, analysis: analysisOf(item)),
      ]..sort((a, b) {
        final byGroup = _scoreGroup(
          a.analysis,
        ).compareTo(_scoreGroup(b.analysis));
        if (byGroup != 0) return byGroup;

        final byScore = (b.analysis.score ?? -1).compareTo(
          a.analysis.score ?? -1,
        );
        return byScore != 0 ? byScore : a.index.compareTo(b.index);
      });
  return [for (final entry in ranked) entry.item];
}

int _scoreGroup(AnalysisDisplay analysis) {
  if (analysis.score == null) return 2;
  return analysis.isV2 ? 0 : 1;
}
