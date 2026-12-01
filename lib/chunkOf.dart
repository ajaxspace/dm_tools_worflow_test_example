/// Splits [xs] into consecutive chunks of at most [size] elements,
/// preserving order.
///
/// The last chunk is smaller than [size] when the length of [xs] is not an
/// exact multiple of [size]. Returns an empty list when [xs] is empty.
///
/// Throws [ArgumentError] if [size] is not positive.
List<List<int>> chunkOf(List<int> xs, int size) {
  if (size <= 0) {
    throw ArgumentError.value(size, 'size', 'must be positive');
  }
  final chunks = <List<int>>[];
  for (var i = 0; i < xs.length; i += size) {
    chunks.add(xs.sublist(i, i + size > xs.length ? xs.length : i + size));
  }
  return chunks;
}
