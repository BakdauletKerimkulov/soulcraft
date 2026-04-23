import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

/// Converts Firestore [Timestamp] <-> Dart [DateTime] for freezed models.
///
/// Handles three input formats:
/// - Firestore [Timestamp] (native)
/// - ISO-8601 string (when CF returns JSON)
/// - Map with `_seconds`/`_nanoseconds` (when Timestamp is JSON-serialised)
class TimestampConverter implements JsonConverter<DateTime, Object?> {
  const TimestampConverter();

  @override
  DateTime fromJson(Object? value) {
    if (value == null) {
      throw ArgumentError('TimestampConverter: got null for non-nullable field');
    }
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.parse(value).toUtc();
    if (value is Map) {
      final seconds = value['_seconds'] ?? value['seconds'];
      final nanos = value['_nanoseconds'] ?? value['nanoseconds'] ?? 0;
      if (seconds is num) {
        return Timestamp(
          seconds.toInt(),
          (nanos is num ? nanos.toInt() : 0),
        ).toDate();
      }
    }
    throw ArgumentError(
      'TimestampConverter: cannot parse ${value.runtimeType} as DateTime',
    );
  }

  @override
  Timestamp toJson(DateTime date) => Timestamp.fromDate(date);
}

/// Nullable variant for optional timestamp fields.
class NullableTimestampConverter implements JsonConverter<DateTime?, Object?> {
  const NullableTimestampConverter();

  @override
  DateTime? fromJson(Object? value) {
    if (value == null) return null;
    return const TimestampConverter().fromJson(value);
  }

  @override
  Object? toJson(DateTime? date) {
    if (date == null) return null;
    return Timestamp.fromDate(date);
  }
}
