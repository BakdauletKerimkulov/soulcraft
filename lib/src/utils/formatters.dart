/// Format seconds into a human-readable Russian duration string.
///
/// Examples: `90` → `"1 мин 30 сек"`, `60` → `"1 мин"`, `45` → `"45 сек"`.
String formatCooldown(int seconds) {
  if (seconds >= 60) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return s == 0 ? '$m мин' : '$m мин $s сек';
  }
  return '$seconds сек';
}
