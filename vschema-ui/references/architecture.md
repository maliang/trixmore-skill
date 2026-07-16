# Architecture

vschema-ui is a Vue 3 package for rendering UI from JSON Schema-like configuration. It is consumed by Trix and can be used outside Lartrix/Thinkrix.

## Source Areas

- `src/components/VSchema`: Vue component entry points.
- `src/parser`: schema parsing and normalization.
- `src/renderer`: render tree behavior.
- `src/registry`: component registry.
- `src/event`: event handling.
- `src/expression`: expression evaluation.
- `src/state`: runtime state management.
- `src/fetch`: generic data fetching.
- `src/plugin` and `src/composables`: plugin and composition APIs.
- `src/types`: public and internal type definitions.
- `src/utils`: shared helpers.

## Public API

Package exports are declared through `package.json` and built into:

- `dist/index.js`
- `dist/index.cjs`
- `dist/index.d.ts`

Keep `src/index.ts` aligned with intended public APIs.

## Boundary With Trix

vschema-ui owns generic rendering mechanics. Trix owns app-specific integration, including Naive UI component adapters, auth/upload behavior, backend API response handling, routes, menus, themes, and admin actions.

