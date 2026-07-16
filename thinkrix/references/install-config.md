# Install, Config, And Routing

## Package Identity

Thinkrix is the ThinkPHP port of Lartrix. It lives in `lartrix-think/` and is commonly installed into a host ThinkPHP app such as `thinkphp_web/`.

Common commands:

```bash
php think thinkrix:publish
php think thinkrix:install
php think thinkrix:module-list
php think thinkrix:module-make
php think thinkrix:module-enable
php think thinkrix:module-disable
php think thinkrix:module-delete
```

`thinkrix:publish` (`PublishAssetsCommand`) does a **clean publish**: if `public/admin` already exists it is deleted first, then re-copied from `resources/admin`. This clears stale hashed assets from previous builds. (Lartrix parity: `php artisan lartrix:publish-assets`, which cleans by default unless `--no-clean`.)

## Config

Primary config file: `lartrix-think/config/thinkrix.php`

Important keys:

- `path`: backend entry path, default `/admin`
- `api_prefix`: API prefix, default `api/admin`
- `guard`: default guard, usually `admin`
- `models`, `controllers`, `tables`: extension points for host apps
- `header`: global search, notification, custom items, fullscreen, language switch, theme buttons
- `modules.paths`: module scan paths
- `notification`: categories and notification models
- `realtime`: polling/WebSocket and behavior actions
- `theme`: default app title, logo, layout, footer, watermark

Entry config is injected into `window.__LARTRIX_CONFIG__` by `SystemController::entry()`. Keep this payload minimal and frontend-safe.

## Routes

Routes live in `lartrix-think/src/routes.php`. Root-level API endpoints such as `/translations` and `/locale` must be registered under the API prefix before nested groups if frontend calls expect `/api/admin/translations` instead of `/api/admin/system/translations`.

Permission middleware uses Thinkrix permission names, for example:

```php
->middleware(\Thinkrix\Middleware\CheckPermission::class, 'system.user.list');
```

## Installation Tables

`InstallCommand` contains fallback table creation. If adding a DB column:

1. Add a migration in `database/migrations`.
2. Add the column to the fallback `CREATE TABLE` SQL in `InstallCommand`.
3. Update model casts/fillable fields.
4. Update installation seed/create helpers if default rows should populate it.
