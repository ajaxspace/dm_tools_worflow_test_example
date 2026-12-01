# dm_tools_worflow_test_example

## Package overview

`dm_tools_worflow_test_example` is a Dart sandbox package for workflow experiments: it exists to exercise the development workflow (tickets, branches, CI runs, reviews) end to end with small, low-risk changes. It hosts workflow-experiment feature modules — string utilities under `lib/`, a parameter smoke app in `bin/param_app.dart`, and contract/probe tests under `test/`. Each module is intentionally tiny and self-contained so workflow legs can land focused, reviewable changes. The package is not published (`publish_to: none`) and is not intended as a production dependency.

## Modules

- `lib/averageOf.dart` — returns the arithmetic mean of a list as a `double` (true division; throws for an empty list).
- `lib/chunkOf.dart` — splits a list into consecutive chunks of at most `size` elements, preserving order.
- `lib/clampNum.dart` — clamps a number to the inclusive range [`min`, `max`].
- `lib/countWords.dart` — counts whitespace-separated words in a string.
- `lib/firstEven.dart` — returns the first even element of a list, or `null` when there is none.
- `lib/flattenOf.dart` — flattens a list of lists of int one level deep.
- `lib/isPalindrome.dart` — palindrome check ignoring case and whitespace.
- `lib/medianOf.dart` — returns the median of a list as a `double` (mean of the two middle elements for even counts; throws for an empty list).
- `lib/padCenter.dart` — centers a string in a field of a given width.
- `lib/rangeOf.dart` — returns the integers from `start` up to `end` exclusive, in ascending order.
- `lib/removeVowels.dart` — strips ASCII vowels (lower- and uppercase) from a string.
- `lib/repeat.dart` — repeats a string a given number of times.
- `lib/rotateOf.dart` — returns a new list with the elements rotated left by `k` positions.
- `lib/slugify.dart` — turns a string into a URL slug.
- `lib/snakeToCamel.dart` — converts `snake_case` identifiers to `camelCase`.
- `lib/string_utils.dart` — small string helpers: `capitalize` and `reverse`.
- `lib/sumOf.dart` — returns the arithmetic sum of all elements in a list (0 for an empty list).
- `lib/swapCase.dart` — flips the case of every letter in a string.
- `lib/truncate.dart` — cuts a string to a maximum length, appending `…` when cut.
- `lib/uniqueOf.dart` — returns a new list with duplicates removed, keeping the first occurrence of every element.
- `lib/wrapText.dart` — greedily wraps a string into lines of a given width.

## Running tests

```bash
dart test --exclude-tags chaos
```

Tests tagged `chaos` (see `dart_test.yaml`) are red by design — they are excluded from the main CI run and executed directly by the Code Drill lane (`.github/workflows/ci-code-chaos.yml`).

## Example

```dart
import 'package:dm_tools_worflow_test_example/repeat.dart';

void main() {
  print(repeat('ab', 3)); // ababab
}
```
