# dm_tools_worflow_test_example

## Package overview

`dm_tools_worflow_test_example` is a Dart sandbox package for workflow experiments: it exists to exercise the development workflow (tickets, branches, CI runs, reviews) end to end with small, low-risk changes. It hosts workflow-experiment feature modules — string utilities under `lib/`, a parameter smoke app in `bin/param_app.dart`, and contract/probe tests under `test/`. Each module is intentionally tiny and self-contained so workflow legs can land focused, reviewable changes. The package is not published (`publish_to: none`) and is not intended as a production dependency.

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
