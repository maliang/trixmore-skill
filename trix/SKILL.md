---
name: trix
description: "Use when working on the shared Trix Vue 3 admin frontend: routes, layouts, Naive UI components, JSON renderer integration, auth/upload API helpers, schema-driven pages, themes, i18n, notifications, tests, builds, docs, or syncing built assets into Lartrix and Thinkrix."
---

# Trix

## Overview

Trix is the shared Vue 3 admin frontend used by Lartrix and Thinkrix. Treat it as the source for admin UI behavior; package backends receive built assets from Trix, not hand-edited `resources/admin` files.

## First Steps

1. Identify whether the change belongs in Trix, vschema-ui, Lartrix, or Thinkrix.
2. Read `references/architecture.md` for project layout and ownership.
3. Read `references/json-renderer.md` when the task involves schema-rendered pages, model adapters, actions, or runtime state.
4. Read `references/backend-contract.md` when the task involves backend-injected config, API responses, auth, uploads, or route/menu payloads.
5. Read `references/validation.md` before reporting verification or syncing assets.

## Core Rules

- Edit `trix/src` for shared frontend behavior. Do not directly edit `lartrix/resources/admin` or `lartrix-think/resources/admin`.
- Keep framework-specific API differences behind config, service helpers, request helpers, or backend payloads.
- Put generic JSON renderer engine changes in `vschema-ui`; put Naive UI, route, auth, upload, and backend integration behavior in Trix.
- Keep public route/menu payloads compatible with Lartrix and Thinkrix: route `meta`, badges, schema sources, permissions, visibility, and layout fields should render the same way.
- Use `pnpm` with the versions declared in `package.json`; Node must satisfy the local engine constraint.
- `pnpm build` creates `trix/dist`; asset syncing is a separate step unless using a workspace script that explicitly syncs.

## Common Workflows

### Runtime Or UI Change

1. Locate source under `trix/src`.
2. Add or update focused Vitest coverage when behavior changes.
3. Run typecheck and tests for the touched area.
4. Build Trix before syncing to backend packages.
5. Copy only build output into backend package admin resources when the change must ship with Lartrix or Thinkrix.

### JSON Renderer Integration

Use Trix for:

- Naive UI component registration and model adapters.
- Backend request/auth token handling.
- Upload URL/header shaping.
- Route/menu payload interpretation.
- App-specific behavior actions and page helpers.

Use vschema-ui for:

- Framework-agnostic schema parsing.
- Renderer lifecycle and state handling.
- Generic expression, event, fetch, registry, and plugin behavior.

### Backend Parity

When a feature must work in both backends, verify the payload rather than copying backend internals. Lartrix and Thinkrix may build the same Trix route from different PHP implementations.

## Common Pitfalls

- Do not fix a schema-rendered page by editing a built asset.
- Do not put Naive UI component names or backend token storage rules into vschema-ui.
- Do not hard-code a single backend API prefix if Lartrix and Thinkrix can configure it.
- Do not bypass shared request helpers for JSON renderer fetches or uploads.
- Do not assume local `vschema-ui/src` changes are consumed until vschema-ui has been built and Trix is using the intended package version.
- Be careful with `pnpm lint`: this repo's lint script runs `--fix` and can change many files.
