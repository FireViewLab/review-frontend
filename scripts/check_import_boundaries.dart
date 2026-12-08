import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';

void main(List<String> args) {
  final printBaseline = args.length == 1 && args.single == '--print-baseline';
  if (args.isNotEmpty && !printBaseline) {
    stderr.writeln(
      'Usage: dart run scripts/check_import_boundaries.dart [--print-baseline]',
    );
    exitCode = 64;
    return;
  }

  final lib = Platform.script.resolve('../lib/');
  // Key by source and target so line movement and equivalent URIs are ignored.
  final violations = <String, String>{};
  for (final file in Directory.fromUri(
    lib,
  ).listSync(recursive: true, followLinks: false)) {
    if (file is! File || !file.path.endsWith('.dart')) continue;

    final source = _libraryPath(file.uri, lib)!;
    final parsed = parseString(content: file.readAsStringSync(), path: source);
    for (final directive
        in parsed.unit.directives.whereType<NamespaceDirective>()) {
      final uris = [
        directive.uri,
        for (final configuration in directive.configurations) configuration.uri,
      ];
      for (final literal in uris) {
        final target = _targetPath(literal.stringValue, file.uri, lib);
        if (target == null) continue;

        final rule = _violatedRule(source.split('/'), target.split('/'));
        if (rule == null) continue;

        final location = parsed.lineInfo.getLocation(literal.offset);
        violations.putIfAbsent(
          '$source -> $target',
          () =>
              '$source:${location.lineNumber}: '
              '$target ($rule)',
        );
      }
    }
  }

  final sortedEdges = violations.keys.toList()..sort();
  if (printBaseline) {
    sortedEdges.forEach(stdout.writeln);
    return;
  }

  final baseline = File.fromUri(
    Platform.script.resolve('import_boundary_baseline.txt'),
  ).readAsLinesSync().toSet();
  final newEdges = sortedEdges
      .where((edge) => !baseline.contains(edge))
      .toList();
  if (newEdges.isEmpty) {
    stdout.writeln(
      'No new import boundary violations (${sortedEdges.length} baselined).',
    );
    return;
  }

  stderr.writeln('Found ${newEdges.length} new import boundary violation(s):');
  for (final edge in newEdges) {
    stderr.writeln(violations[edge]);
  }
  exitCode = 1;
}

String? _targetPath(String? value, Uri source, Uri lib) {
  final uri = value == null ? null : Uri.tryParse(value);
  if (uri == null) return null;

  final Uri target;
  if (uri.isScheme('package')) {
    if (uri.pathSegments.firstOrNull != 're_view_front') return null;
    target = lib.resolveUri(Uri(pathSegments: uri.pathSegments.skip(1)));
  } else {
    target = source.resolveUri(uri);
  }
  return _libraryPath(target.normalizePath(), lib);
}

String? _libraryPath(Uri file, Uri lib) {
  if (!file.isScheme('file') ||
      file.authority != lib.authority ||
      !file.path.startsWith(lib.path)) {
    return null;
  }
  return 'lib/${file.path.substring(lib.path.length)}';
}

String? _violatedRule(List<String> source, List<String> target) {
  if (source.length >= 5 &&
      source[1] == 'features' &&
      const {
        'search',
        'product_detail',
        'external_product',
      }.contains(source[2]) &&
      source[3] == 'presentation' &&
      source[4] != 'providers') {
    final isFeatureData =
        target.length >= 5 && target[1] == 'features' && target[3] == 'data';
    final isContractDto =
        target.length >= 4 &&
        target[1] == 'core' &&
        target[2] == 'contracts' &&
        target.last.endsWith('_dto.dart');
    if (isFeatureData || isContractDto) {
      return 'presentation must access data through providers or domain APIs';
    }
  }

  if (target[1] != 'features') return null;
  if (source[1] == 'shared') return 'shared must not depend on features';
  if (source[1] != 'features' || source.length < 4 || target.length < 5) {
    return null;
  }

  final sourceLayer = source[3];
  final targetLayer = target[3];
  if (sourceLayer == 'domain' &&
      (targetLayer == 'data' || targetLayer == 'presentation')) {
    return 'domain must not depend on data or presentation';
  }
  if (source[2] != target[2] && targetLayer == 'data') {
    return 'a feature must not depend on another feature’s data layer';
  }
  return null;
}
