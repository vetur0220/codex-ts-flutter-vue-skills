---
name: vue-feature
description: Build and refactor Vue 3 + TypeScript features with a consistent module structure, typed API/state handling, and test coverage. Use when implementing or modifying pages/components/composables/stores in `*.vue` and `*.ts` files, especially for requests involving Vue Router, Pinia, async data flow, and Vitest.
---

# Vue Feature

Implement vertical feature slices that are easy to review and test. Prefer minimal, typed, and composable code over large monolithic components.

## Quick Start

1. Confirm stack from `package.json` and existing folders (`src/router`, `src/stores`, `src/views`).
2. If user asks for a new module skeleton, run:
   - `bash scripts/new-feature.sh <name> <base_dir>`
   - Example: `bash scripts/new-feature.sh monitor src/features`
3. Fill business logic in generated files and wire route/store only when needed.
4. Run project checks (`test`, `lint`, `typecheck`) with the repo's existing package manager.

## Workflow

### 1) Map the request

- Extract route/page requirement, data flow, and acceptance criteria.
- Identify whether task is:
  - New feature module
  - Component refactor
  - Store/API typing fix
  - Test backfill

### 2) Define boundaries before coding

- Keep UI in `*.vue`.
- Keep async/data orchestration in composables or store actions.
- Keep DTO/type definitions close to API boundary.
- Avoid introducing globals unless project already uses them.

### 3) Implement in this order

1. Types and API contract (`types.ts`, API client typing)
2. Store/composable state transitions and error handling
3. View/component rendering
4. Router registration (if page-level feature)
5. Tests for critical branches (loading/success/error)

### 4) Verify

- Ensure no `any` added without justification.
- Ensure loading and empty states render deterministically.
- Ensure user-visible errors are handled.
- Run the local checks available in the repo.

## References

- Use [implementation-checklist.md](references/implementation-checklist.md) when a task spans multiple files or includes refactor risk.
- Use `scripts/new-feature.sh` for fast skeleton creation, then adapt paths to project conventions.
