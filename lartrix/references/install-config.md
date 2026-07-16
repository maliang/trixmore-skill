# Install, Config, Routes, And Service Providers

Use this reference for Lartrix installation commands, config publishing, routes, assets, and Laravel service-provider behavior.

## Package Identity

Lartrix is a Laravel package. It should use Laravel package conventions rather than ThinkPHP fallback patterns.

Common commands:

```bash
php artisan lartrix:install
php artisan lartrix:publish-assets
php artisan vendor:publish --tag=lartrix-config
php artisan vendor:publish --tag=lartrix-assets
```

## Config

Primary config file: `lartrix/config/lartrix.php`.

Important keys:

- `path`: backend entry path, default `/admin`
- `api_prefix`: API prefix, default `api/admin`
- `guard`: default guard, usually `admin`
- `models`, `controllers`, `tables`: extension points for host apps
- `header`: global search, notification, custom items, fullscreen, language switch, theme buttons
- `notification`: categories and notification models
- `realtime`: polling/WebSocket and behavior actions
- `theme`: default app title, logo, layout, footer, watermark

Use `theme.appTitle`, not `app_title`, for public theme config.

## Service Provider

Check `lartrix/src/LartrixServiceProvider.php` when adding routes, middleware, translations, views, commands, migrations, publishing groups, or frontend assets.

Prefer Laravel package APIs:

- `mergeConfigFrom`
- `loadRoutesFrom`
- `loadMigrationsFrom`
- `loadTranslationsFrom`
- `publishes`
- `commands`

## Auth Config

Install should ensure the host `config/auth.php` contains both:

```php
'guards' => [
    'admin' => [
        'driver' => 'sanctum',
        'provider' => 'admins',
    ],
],

'providers' => [
    'admins' => [
        'driver' => 'eloquent',
        'model' => \Lartrix\Models\AdminUser::class,
    ],
],
```

Avoid brittle exact-string replacement. Laravel auth files vary across versions. Use scoped insertion around `guards.web` and `providers.users`, and warn if insertion cannot be done safely.

## Assets

`lartrix/resources/admin` contains built Trix assets. Do not edit them manually. Change `trix/src`, build, then sync `trix/dist`.
