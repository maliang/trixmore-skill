---
name: vschema-ui
description: "Use when working on vschema-ui, the Vue 3 JSON Schema renderer: parser, renderer, registry, events, expressions, state, fetch, plugin/composables, type API, package exports, tests, docs, builds, or integration boundaries with Trix."
---

# vschema-ui

## Overview

vschema-ui is the framework-agnostic Vue 3 JSON Schema renderer used by Trix. Keep it generic, typed, tested, and free of Lartrix, Thinkrix, or Naive UI assumptions.

## First Steps

1. Identify whether the change belongs in vschema-ui or in Trix integration.
2. Read `references/architecture.md` for source layout and public API boundaries.
3. Read `references/runtime.md` for parser, renderer, event, expression, state, fetch, registry, and model responsibilities.
4. Read `references/actions-expressions-security.md` when the task involves actions, templates, scripts, fetches, WebSocket, or clipboard behavior.
5. Read `references/validation.md` before reporting verification.

## Core Rules

- Keep core behavior component-library agnostic.
- Do not add Naive UI component names, Lartrix/Thinkrix API prefixes, auth token storage keys, or admin-route assumptions to vschema-ui.
- Put Trix-specific adapters, request helpers, uploads, and backend payload normalization in Trix.
- Preserve public exports from `src/index.ts` and generated declarations.
- Add nearby Vitest coverage for parser, renderer, event, expression, fetch, state, registry, or type changes.
- Treat `ScriptAction`-style execution as trusted-schema behavior, not a sandbox for untrusted user input.

## Common Workflows

### Runtime Behavior Change

1. Locate the owning subsystem under `src`.
2. Add or update focused tests before changing behavior.
3. Keep changes generic and schema-driven.
4. Run typecheck, tests, and build.

### Integration Boundary Decision

Use vschema-ui for generic capabilities:

- schema parsing and normalization
- render tree generation
- event dispatch and expression evaluation
- runtime state access
- generic fetch behavior
- component registry mechanics
- plugin/composable APIs

Use Trix for product integration:

- Naive UI adapters
- auth/upload headers
- admin route metadata
- Lartrix/Thinkrix response normalization
- app-specific actions

## Common Pitfalls

- Do not fix a Trix-only Naive UI issue by hard-coding component behavior in vschema-ui.
- Do not couple tests to Lartrix or Thinkrix payload examples unless the assertion is genuinely generic.
- Do not forget declaration output; package consumers rely on `dist/index.d.ts`.
- Do not change exports without checking downstream Trix imports.
- Do not assume Trix consumes local source changes until vschema-ui has built its `dist` output and Trix is using the intended package version.
