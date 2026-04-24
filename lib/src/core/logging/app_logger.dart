import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

/// App-wide logger. Wraps `package:logging` and auto-forwards errors
/// to Crashlytics in release mode.
///
/// Usage:
/// ```dart
/// final _log = AppLogger('TasksRepository');
/// _log.info('Loading tasks for uid=$uid');
/// _log.warning('CF timeout', error: e, stackTrace: st);
/// ```
class AppLogger {
  AppLogger(String name) : _logger = Logger(name);

  final Logger _logger;

  String get name => _logger.name;

  void fine(String message, {Object? data}) {
    _logger.fine(_format(message, data));
  }

  void info(String message, {Object? data}) {
    _logger.info(_format(message, data));
  }

  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Object? data,
  }) {
    _logger.warning(_format(message, data), error, stackTrace);
    if (!kDebugMode && !kIsWeb && error != null) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        reason: '${_logger.name}: $message',
        fatal: false,
      );
    }
  }

  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Object? data,
  }) {
    _logger.severe(_format(message, data), error, stackTrace);
    if (!kIsWeb && error != null) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        reason: '${_logger.name}: $message',
        fatal: false,
      );
    }
  }

  String _format(String message, Object? data) {
    if (data == null) return message;
    return '$message $data';
  }
}

/// One-time initialization. Call from main() before runApp().
void initAppLogging() {
  Logger.root.level = kDebugMode ? Level.FINE : Level.WARNING;

  Logger.root.onRecord.listen((record) {
    if (kDebugMode) {
      debugPrint('[${record.level.name}] ${record.loggerName}: ${record.message}');
      if (record.error != null) {
        debugPrint('  error: ${record.error}');
      }
      if (record.stackTrace != null) {
        debugPrint('  stack: ${record.stackTrace}');
      }
    }
  });
}
