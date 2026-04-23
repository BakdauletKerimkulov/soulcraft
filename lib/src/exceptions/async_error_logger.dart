import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'async_error_logger.g.dart';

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
      final error = newValue.error;
      final stack = newValue.stackTrace;
      debugPrint('[AsyncError] ${provider.name ?? provider.runtimeType}: $error');
      debugPrint('$stack');
    }
  }
}

/// Simple error logger used by [AppBootstrap] for framework-level errors.
class ErrorLogger {
  const ErrorLogger();
  void logError(Object error, StackTrace? stackTrace) {
    debugPrint('[Error] $error');
    if (stackTrace != null) debugPrint('$stackTrace');
  }
}

@Riverpod(keepAlive: true)
ErrorLogger errorLogger(Ref ref) {
  return ErrorLogger();
}
