import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Receives uncaught framework and runtime errors from the app.
abstract interface class AppErrorReporter {
  void report(Object error, StackTrace? stack);
}

/// Installs the global handlers before starting the app in the same zone.
void runWithErrorHandlers(
  Future<void> Function() startApp, {
  AppErrorReporter? reporter,
}) {
  void report(Object error, StackTrace? stack) {
    try {
      reporter?.report(error, stack);
    } catch (reporterError, reporterStack) {
      if (kDebugMode) {
        debugPrint('Error reporter failed: $reporterError\n$reporterStack');
      }
    }
  }

  void handleUncaughtError(Object error, StackTrace stack) {
    if (kDebugMode) debugPrint('Uncaught $error\n$stack');
    report(error, stack);
  }

  void start() {
    WidgetsFlutterBinding.ensureInitialized();
    FlutterError.onError = (details) {
      if (kDebugMode) FlutterError.presentError(details);
      report(details.exception, details.stack);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      handleUncaughtError(error, stack);
      return true;
    };
    if (kReleaseMode) {
      ErrorWidget.builder = (_) => const _ErrorFallback();
    }
    unawaited(startApp());
  }

  if (kIsWeb) {
    // Flutter Web does not dispatch uncaught Dart errors to onError.
    runZonedGuarded(start, handleUncaughtError);
  } else {
    start();
  }
}

class _ErrorFallback extends StatelessWidget {
  const _ErrorFallback();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Color(0xFFF5F5F5),
      child: Center(
        child: Icon(
          Icons.error_outline,
          color: Color(0xFF9E9E9E),
          textDirection: TextDirection.ltr,
        ),
      ),
    );
  }
}
