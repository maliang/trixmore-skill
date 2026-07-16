---
name: lartrix
description: "Use when working on Lartrix or Laravel host apps using Lartrix: installation, config publishing, CrudController CRUD, service providers, Eloquent models, Sanctum, Spatie Permission, nwidart modules, module Seeders, tree menus and permissions, schema UI, uploads, i18n, notifications, themes, Trix frontend sync, validation, releases, and version tags."
---

# Lartrix

## Purpose

Use this skill to work on Lartrix, the Laravel admin package that mirrors Thinkrix at the product level but should use Laravel-native patterns. Prefer Laravel, Eloquent, Sanctum, Spatie Permission, service providers, vendor publishing, and nwidart/laravel-modules over ThinkPHP-style ports or custom mechanisms.

## First Steps

1. Identify which layer is involved:
   - `lartrix/`: Laravel backend package, config, migrations, service providers, controllers, models, schema builders, commands, package resources.
   - `trix/`: Vue 3 admin frontend and shared runtime behavior.
   - `vschema-ui/`: JSON schema renderer used by Trix.
   - `test_laravel/` or another host app: Laravel app consuming Lartrix.
   - `lartrix-think/`: ThinkPHP counterpart. Check it only for product parity, not implementation patterns.
2. Read the relevant reference before changing code:
   - Install/config/routes/service provider/assets: `references/install-config.md`
   - Schema UI and CRUD pages: `references/schema-ui.md`
   - Laravel modules and nwidart integration: `references/modules.md`
   - i18n and language publishing: `references/i18n.md`
   - Auth, upload, token, and JSON renderer requests: `references/auth-upload.md`
   - Theme, site title, loading page, and footer settings: `references/theme.md`
   - Notifications, badges, realtime, custom behavior actions: `references/notifications.md`
   - Validation/build/resource sync: `references/validation.md`
   - Version bumps, commits, tags, and release pushes: `references/release.md`
3. Preserve cross-project rules:
   - Do not edit `lartrix/resources/admin` by hand. Change `trix/src`, build Trix, then sync `trix/dist` into `lartrix/resources/admin`.
   - When a feature exists in both Lartrix and Thinkrix, keep public payloads aligned, but keep framework internals idiomatic to Laravel.
   - In Lartrix PHP code, use Laravel APIs. Do not copy ThinkPHP/ThinkORM patterns into Lartrix.

## Workflows

### Backend API Or Schema UI Change

1. For ordinary create/read/update/delete pages, build on `Lartrix\Controllers\CrudController` first; override its configuration/hooks instead of writing a one-off controller.
2. Find the controller in `lartrix/src/Controllers` or the module's controller directory.
3. Check related Eloquent model casts/fillable fields, migrations, config keys, service providers, and routes.
4. If the page is schema-rendered, update PHP schema builders and JSON actions, not built frontend assets.
5. Add or update focused checks in `lartrix/tests/core_regression.php` when guarding fragile behavior.
6. Run PHP lint and the relevant regression commands from `references/validation.md`.

### Laravel Module Change

1. Prefer nwidart/laravel-modules conventions for module discovery, providers, config, migrations, routes, lang, views, and composer metadata.
2. Put every module-owned menu and permission in the module's `Database/Seeders` files. Do not declare new module menus or permissions in `module.json`, package config, providers, migrations, or Lartrix core seeders.
3. Declare both permissions and menus as nested `children` trees, then seed both trees recursively. Seed permissions before menus; create each parent before its children.
4. Make recursive seeding idempotent with the stable key `name + guard_name`; always write computed `parent_id`, `module`, and `guard_name` explicitly so they override node input. Read `references/modules.md` before creating or reviewing a module Seeder.
5. Use Laravel publishing and provider bootstrapping before inventing a custom filesystem scanner.
6. Check Thinkrix only for product-level expectations such as menu shape, badge payloads, or API response shape.

### Trix Runtime Or UI Change

1. Change source in `trix/src`.
2. Add focused Vitest coverage under `trix/test` when behavior changes.
3. Build Trix.
4. Sync `trix/dist` into `lartrix/resources/admin`.
5. Sync to `lartrix-think/resources/admin` only when the shared frontend behavior should also ship with Thinkrix.

### Thinkrix Parity Check

Use Thinkrix as a product parity reference, not an implementation template.

- Align public payloads such as `realtime.behaviors`, menu `meta.badge`, header custom item `badge`, theme `appTitle/logo`, and translation route shape.
- Do not align Laravel internals to ThinkPHP internals. Lartrix should keep Laravel service providers, Eloquent relations, middleware, policies/guards, Sanctum, Spatie Permission, and nwidart modules.
- If parity creates a framework conflict, keep Laravel-native implementation and document the difference in the relevant reference.

## Common Pitfalls

- Do not write ThinkPHP helpers or ThinkORM relation code in Lartrix. Use Eloquent, collections, query builders, and Laravel facades.
- Do not bypass Spatie Permission for role/permission behavior unless the request explicitly changes that contract.
- Do not hand-roll standard CRUD controllers when `CrudController` can express the behavior through model, resource, schema, permission, and hook overrides.
- Do not make Lartrix modules mimic Thinkrix filesystem modules. Use nwidart/laravel-modules and Laravel providers when available.
- Do not use flat menu or permission arrays in module Seeders. A flat loop hides ownership hierarchy and makes parent resolution order-dependent.
- Do not put new module menus or permissions in `module.json`, config, providers, migrations, or application-level Seeders. Existing loaders may keep `module.json` compatibility, but Seeder is the source of truth for new modules.
- Do not directly edit built `resources/admin` assets.
- Avoid duplicate top-level keys in PHP language arrays; PHP keeps the last duplicate key and silently drops earlier translations.
- For JSON renderer calls, remember some action arguments only evaluate top-level template strings. Prefer simple string args or Trix helper methods for runtime state.

## Output Expectations

When answering a user:

- State whether Lartrix, Trix, vschema-ui, or host Laravel app code changed.
- Mention Laravel-native mechanisms used, especially service providers, publishing, migrations, guards/providers, Sanctum, Spatie Permission, or nwidart modules.
- Include exact config examples when the user-facing feature requires configuration.
- Report validation commands run and any tests that could not run.
