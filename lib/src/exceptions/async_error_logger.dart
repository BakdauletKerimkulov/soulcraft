import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/logging/app_logger.dart';

part 'async_error_logger.g.dart';

final _log = AppLogger('AsyncErrorLogger');

/// Riverpod observer that logs every [AsyncError] emitted by any provider.
class AsyncErrorLogger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    if (newValue is AsyncError) {
      _log.warning(
        '${provider.name ?? provider.runtimeType}: ${newValue.error}',
        error: newValue.error,
        stackTrace: newValue.stackTrace,
      );
    }
  }
}

/// Simple error logger used by [AppBootstrap] for framework-level errors.
class ErrorLogger {
  const ErrorLogger();
  void logError(Object error, StackTrace? stackTrace) {
    _log.error('$error', error: error, stackTrace: stackTrace);
  }
}

@Riverpod(keepAlive: true)
ErrorLogger errorLogger(Ref ref) {
  return ErrorLogger();
}
