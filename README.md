# dm_tools_worflow_test_example

## Running tests

```bash
dart test --exclude-tags chaos
```

Tests tagged `chaos` (see `dart_test.yaml`) are red by design — they are excluded from the main CI run and executed directly by the Code Drill lane (`.github/workflows/ci-code-chaos.yml`).
