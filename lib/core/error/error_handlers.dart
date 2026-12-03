import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Receives uncaught framework and runtime errors from the app.
abstract interface class AppErrorReporter {
  void report(Object error, StackTrace? stack);
}

/// Installs global handlers for framework and runtime errors.
void installErrorHandlers({AppErrorReporter? reporter}) {
  if (kIsWeb) return;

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
