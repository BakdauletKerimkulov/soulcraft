import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'exceptions/async_error_logger.dart';
import 'localization/string_hardcoded.dart';

/// Bootstrapper — initializes services and builds the root widget.
class AppBootstrap {
  /// Create a [ProviderContainer] so we can read providers before
  /// `runApp`. Matches the Firebase Masterclass reference pattern.
  ProviderContainer createContainer() {
    return ProviderContainer(observers: [if (kDebugMode) _ProviderLogger()]);
  }

  Future<void> initServices(ProviderContainer container) async {
    // Nothing blocking — all eager init moved to appStartup provider.
  }

  /// Build the root widget tree.
  ///
  /// Activates long-lived services (e.g. [UserSessionService]) by reading
  /// their providers from the [container] **before** Flutter renders the
  /// first frame — guarantees listeners are set up immediately.
  Widget createRootWidget({required ProviderContainer container}) {
    // Register global error handlers.
    final errorLogger = container.read(errorLoggerProvider);
    registerErrorHandler(errorLogger);

    return UncontrolledProviderScope(
      container: container,
      child: const SoulcraftApp(),
    );
  }

  void registerErrorHandler(ErrorLogger errorLogger) {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      errorLogger.logError(details.exception, details.stack);
    };
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      errorLogger.logError(error, stack);
      return true;
    };

    ErrorWidget.builder = (FlutterErrorDetails details) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: Text('Произошла ошибка'.hardcoded),
        ),
        body: Center(child: Text(details.toString())),
      );
    };
  }
}

/// Logs provider lifecycle events in debug mode.
class _ProviderLogger extends ProviderObserver {
  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    debugPrint('Provider created: ${provider.name ?? provider.runtimeType}');
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    debugPrint('Provider disposed: ${provider.name ?? provider.runtimeType}');
  }
}
