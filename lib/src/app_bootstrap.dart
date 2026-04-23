import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/logging/app_logger.dart';
import 'localization/string_hardcoded.dart';

/// Bootstrapper — initializes services and builds the root widget.
class AppBootstrap {
  ProviderContainer createContainer() {
    return ProviderContainer(
      observers: [
        if (kDebugMode) _ProviderLogger(),
        _ProviderErrorLogger(),
      ],
    );
  }

  Future<void> initServices(ProviderContainer container) async {
    // All eager init moved to appStartup provider.
  }

  Widget createRootWidget({required ProviderContainer container}) {
    _registerErrorWidget();

    return UncontrolledProviderScope(
      container: container,
      child: const SoulcraftApp(),
    );
  }

  void _registerErrorWidget() {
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

/// Forwards provider errors to AppLogger (→ Crashlytics in release).
class _ProviderErrorLogger extends ProviderObserver {
  final _log = AppLogger('ProviderContainer');

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    if (newValue is AsyncError) {
      _log.warning(
        'Provider error: ${provider.name ?? provider.runtimeType}',
        error: newValue.error,
        stackTrace: newValue.stackTrace,
      );
    }
  }
}
