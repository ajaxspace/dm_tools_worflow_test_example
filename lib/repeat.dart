/// Returns [s] concatenated [times] times.
///
/// Returns an empty string when [times] is zero or [s] is empty.
///
/// Throws [ArgumentError] if [times] is negative.
String repeat(String s, int times) {
  if (times < 0) {
    throw ArgumentError.value(times, 'times', 'must be non-negative');
  }
  return s * times;
}
