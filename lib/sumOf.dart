/// Returns the arithmetic sum of all elements in [xs]; 0 for an empty list.
int sumOf(List<int> xs) => xs.fold(0, (a, b) => a + b);
