# dm_tools_worflow_test_example

## Package overview

`dm_tools_worflow_test_example` is a Dart sandbox package for workflow experiments: it exists to exercise the development workflow (tickets, branches, CI runs, reviews) end to end with small, low-risk changes. It hosts workflow-experiment feature modules — string utilities under `lib/`, a parameter smoke app in `bin/param_app.dart`, and contract/probe tests under `test/`. Each module is intentionally tiny and self-contained so workflow legs can land focused, reviewable changes. The package is not published (`publish_to: none`) and is not intended as a production dependency.

## Modules

- `lib/countWords.dart` — counts whitespace-separated words in a string.
- `lib/isPalindrome.dart` — palindrome check ignoring case and whitespace.
- `lib/padCenter.dart` — centers a string in a field of a given width.
- `lib/removeVowels.dart` — strips ASCII vowels (lower- and uppercase) from a string.
- `lib/repeat.dart` — repeats a string a given number of times.
- `lib/slugify.dart` — turns a string into a URL slug.
- `lib/snakeToCamel.dart` — converts `snake_case` identifiers to `camelCase`.
- `lib/string_utils.dart` — small string helpers: `capitalize` and `reverse`.
- `lib/swapCase.dart` — flips the case of every letter in a string.
- `lib/truncate.dart` — cuts a string to a maximum length, appending `…` when cut.
- `lib/wrapText.dart` — greedily wraps a string into lines of a given width.

## Running tests

```bash
dart test --exclude-tags chaos
```

Tests tagged `chaos` (see `dart_test.yaml`) are red by design — they are excluded from the main CI run and executed directly by the Code Drill lane (`.github/workflows/ci-code-chaos.yml`).
