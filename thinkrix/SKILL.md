---
name: thinkrix
description: "Use when working on Thinkrix or ThinkPHP host apps using Thinkrix: config, routes, CrudController CRUD, controllers, models, schema UI, modules, module Seeders, tree menus and permissions, uploads, auth, i18n, notifications, theme settings, Trix frontend sync, validation, releases, and Lartrix parity checks."
---

# Thinkrix

## Purpose

Use this skill to work on Thinkrix, a ThinkPHP admin package that mirrors Lartrix and shares the Trix Vue frontend. Prefer existing Thinkrix patterns over inventing new framework abstractions.

## First Steps

1. Identify which layer is involved:
   - `lartrix-think/`: ThinkPHP backend package, config, migrations, schema components, controllers, services.
   - `trix/`: Vue 3 admin frontend and shared runtime behavior.
   - `lartrix/`: Laravel counterpart. Check it when parity is required.
   - `thinkphp_web/`: host ThinkPHP app used to exercise the package.
2. Read the relevant reference before changing code:
   - Install/config/routes: `references/install-config.md`
   - Schema UI and CRUD pages: `references/schema-ui.md`
     (also covers `OneImgUp` single-image upload, date/time picker binding via `modelAdapters`, and `Icon`/`SvgIcon` sizing)
   - Modules: `references/modules.md`
   - i18n: `references/i18n.md`
   - Auth, upload, token, and JSON renderer requests: `references/auth-upload.md`
   - Theme, site title, loading page, and footer settings: `references/theme.md`
   - Notifications, badges, realtime, custom behavior actions: `references/notifications.md`
   - Validation/build/resource sync: `references/validation.md`
   - Version bumps, commits, tags, and release pushes: `references/release.md`
3. Preserve cross-project rules:
   - Do not edit `lartrix-think/resources/admin` by hand. Change `trix`, build it, then sync `trix/dist`.
   - When a capability belongs to both Thinkrix and Lartrix, keep the config and API shape aligned unless the framework requires a difference.
   - In Thinkrix PHP code, use ThinkPHP/ThinkORM APIs, not Laravel helpers.

## Workflows

### Backend API Or Schema UI Change

1. For ordinary create/read/update/delete pages, build on `Thinkrix\Controllers\CrudController` first; override its configuration/hooks instead of writing a one-off controller.
2. Find the controller in `lartrix-think/src/Controllers` or the module's controller directory.
3. Check related model casts/fillable fields and table migrations.
4. If the page is schema-rendered, update the schema components and JSON expression actions, not static frontend pages.
5. Add or update regression checks in `lartrix-think/tests/core_regression.php` when guarding framework-port mistakes or critical behavior.
6. Run PHP lint and the regression scripts from `references/validation.md`.

### Trix Runtime Or UI Change

1. Change source in `trix/src`.
2. Add focused Vitest coverage under `trix/test` when behavior changes.
3. Build Trix.
4. Sync `trix/dist` into `lartrix-think/resources/admin`; update `lartrix/resources/admin` only via the same build/sync rule if the Laravel package includes built assets.

### Lartrix Parity Check

When the user asks whether Lartrix also supports the feature, compare:

- Config keys: `config/thinkrix.php` vs `config/lartrix.php`
- Controllers and entry config injection
- Model fields/casts and migrations/stubs
- Schema component methods
- Trix frontend expectations

Keep public payload shapes identical where possible, for example `realtime.behaviors`, menu `meta.badge`, and header custom item `badge`.

### Thinkrix Module Change

1. Keep module filesystem and command behavior native to ThinkPHP/Thinkrix.
2. Put every module-owned menu and permission in the module's `database/seeders` files. Do not declare them in `module.json`, package config, providers, migrations, or Thinkrix core seeders.
3. Declare both permissions and menus as nested `children` trees, then seed both trees recursively. Seed permissions before menus; create each parent before its children.
4. Make recursive seeding idempotent with the stable key `name + guard_name`; always write `parent_id`, `module`, and `guard_name` explicitly. Read `references/modules.md` before creating or reviewing a module Seeder.
5. Use ThinkORM `where(...)->find()`, `create()`, `save()`, and local model config. Do not use Laravel `updateOrCreate()`, Eloquent collections, or Laravel helper APIs.

## Common Pitfalls

- ThinkPHP `think\Db` is not Laravel DB; avoid static Laravel-style calls such as `Db::name()` if the local codebase has already moved away from them.
- ThinkORM relations and collection methods differ from Eloquent. Do not use `relationLoaded()` or Laravel collection-only helpers in Thinkrix models.
- ThinkPHP responses must return strings/numbers/Response objects as content; do not pass arrays where the framework expects rendered content.
- Do not hand-roll standard CRUD controllers when `CrudController` can express the behavior through model, resource, schema, permission, and hook overrides.
- Frontend JSON renderer expressions use strings like `{{ slotData.row.status ? ... }}`; keep PHP-side translated labels outside frontend `__t()` calls.
- `NTimePicker`/`NDatePicker` bound with a string or empty string via `model` throw `RangeError: Invalid time value`. This is fixed by `modelAdapters` registered in Trix (`trix/src/plugins/json-renderer.ts`); keep `vschema-ui` core free of specific component names. See `references/schema-ui.md`.
- `Icon`/`SvgIcon` size is controlled by CSS `font-size` (SvgIcon) or `width`/`height` (Icon), not a `size` attribute; the PHP `->size()` builder already maps to the correct target.
- Menu route metadata is the bridge between backend menus and Trix routes. If a new menu behavior is needed, pass it through `meta`.
- Trix auth token access should flow through shared request/json-renderer auth helpers. Do not hard-code browser storage names such as `token` if config can define a different key.
- Do not use flat menu or permission arrays in module Seeders. A flat loop hides ownership hierarchy and makes parent resolution order-dependent.
- Do not put module menus or permissions in `module.json`, config, providers, migrations, or application-level Seeders. The module Seeder owns their complete lifecycle.

## Output Expectations

When answering a user:

- State which layer changed.
- Include exact config examples for user-facing features.
- Mention required migrations or publish/build commands.
- Report validation commands run and any tests that could not run.
