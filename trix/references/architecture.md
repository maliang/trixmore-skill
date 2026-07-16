# Architecture

Trix is a Vue 3, Vite, TypeScript, Naive UI admin frontend. It depends on `vschema-ui` for schema rendering and is consumed by Lartrix and Thinkrix through built static assets.

## Ownership

- `trix/src`: source of shared admin UI behavior.
- `trix/test`: Vitest coverage for frontend behavior.
- `trix/docs`: VitePress documentation.
- `lartrix/resources/admin`: built assets copied from Trix.
- `lartrix-think/resources/admin`: built assets copied from Trix.

Do not hand-edit backend `resources/admin` directories. Change Trix source, build, then sync the dist output.

## Technology

- Vue 3
- Vite
- TypeScript
- Naive UI
- Pinia
- Vue Router
- vue-i18n
- vschema-ui
- Vitest

The package requires Node `>=20.19.0` and pnpm `>=10.5.0`.

## Placement Guide

- Route guards, menus, layout, theme, tabs, header actions: Trix.
- Backend API wrappers, auth header injection, upload integration: Trix.
- Naive UI component adapters for schema fields: Trix.
- Generic schema parser, renderer, event, expression, fetch, registry, plugin behavior: vschema-ui.
- PHP schema payload builders: Lartrix or Thinkrix.

