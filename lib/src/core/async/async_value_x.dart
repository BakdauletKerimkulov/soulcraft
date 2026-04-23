import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Helpers for working with [AsyncValue] in UI.
extension AsyncValueX<T> on AsyncValue<T> {
  /// True if currently loading OR refreshing.
  bool get isLoadingOrRefreshing => isLoading || isRefreshing;

  /// Map to another type, preserving loading/error state.
  AsyncValue<R> mapData<R>(R Function(T value) mapper) {
    return when(
      data: (v) => AsyncData(mapper(v)),
      loading: () => const AsyncLoading(),
      error: (e, st) => AsyncError(e, st),
    );
  }
}
