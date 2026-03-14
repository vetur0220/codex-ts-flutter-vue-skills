# Vue Feature Implementation Checklist

## Scope

- Confirm route-level vs component-level change.
- Confirm API contract and required fields.
- Confirm loading, empty, and error UX states.

## Types and Data

- Define DTO/request/response types first.
- Keep network boundary typed; avoid untyped passthrough data.
- Do not add `any` unless unavoidable and documented.

## State and Side Effects

- Keep async transitions explicit: idle/loading/success/error.
- Ensure only one source of truth for feature state.
- Handle cancellation/debouncing only when request pattern needs it.

## UI

- Keep template focused on rendering state.
- Move business logic from `*.vue` into composable/store if it grows.
- Use stable keys in loops and deterministic conditional rendering.

## Tests

- Add at least one happy-path test for store/composable logic.
- Add one error-path test when async calls are involved.
- Cover branch logic that can regress during refactor.

## Delivery

- Run lint/typecheck/test commands used by the project.
- Keep changes minimal and explain tradeoffs for non-trivial decisions.
