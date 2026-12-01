/// Flattens a list of lists of int one level deep.
///
/// Returns the elements of every inner list of [xs], concatenated in order:
/// the elements of the first inner list, then the second, and so on. Empty
/// inner lists contribute nothing. Only one level is removed — the inner
/// lists themselves must already contain elements, not further nesting.
List<int> flattenOf(List<List<int>> xs) => [for (final inner in xs) ...inner];
