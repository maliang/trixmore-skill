# Theme, Site Title, Loading Page, And Footer

Thinkrix sends theme and site settings to Trix through entry/config endpoints and `theme` settings.

## Backend Settings

Key files:

- `lartrix-think/config/thinkrix.php`
- `lartrix-think/src/Models/Setting.php`
- `lartrix-think/src/Controllers/SettingController.php`
- `lartrix-think/src/Controllers/SystemController.php`
- `lartrix-think/src/Controllers/AuthController.php`

The backend merges standalone site settings with theme config so these update together:

- `appTitle` / `app_title` -> `appTitle`
- `logo` -> `logo`
- `copyright` -> footer/copyright text when applicable

`Setting::fetchThemeConfig()` treats the **`theme.*` setting as authoritative** (it is what the system settings form saves via `syncThemeSettings`), and only falls back to standalone settings (`appTitle`/`app_title`/`logo`/`copyright`) when a key is absent from `theme`. `SettingController::formUi()` must read initial data through `fetchThemeConfig()` too, so the settings page shows exactly what `auth/config` / entry config report.

The frontend entry config should include:

- `appTitle`
- `logo`
- `locale`
- `fallbackLocale`
- `languages`
- `translationsUrl`
- `realtime`

## Frontend Consumers

Key Trix files:

- `trix/src/config/backend.ts`
- `trix/src/plugins/loading.ts`
- `trix/src/store/modules/theme/shared.ts`
- `trix/src/store/modules/theme/index.ts`
- `trix/src/router/guard.ts`
- `trix/src/views/login/index.vue`

Site title must affect:

- browser document title
- login page title
- loading page title
- layout/menu top title
- watermark default text if configured that way

## Login Page

The login page is schema-driven from `SystemController::loginPage()` (not a static Vue page): animated SVG background, wave/gradient layers, logo header, and login form are built via `build*` helper methods returning schema. Translate all copy in PHP (keys under `system.login.*`); bake any strings used inside `{{ }}` expressions or `script` actions with `json_encode(__t(...))` so the frontend does not need `__t`. Use `$methods.$message` (not `window.$message`) in script actions.

## Logo Sizing

Login page, menu-top (`GlobalLogo`), and loading page logos are **height-limited, width-auto** (`height` fixed, `width: auto`) so wide logos are not squished:

- Login page (backend schema): `Html::make('img')->props(['src' => $logo, 'style' => ['height' => '48px', 'width' => 'auto']])`.
- Menu top (`trix/src/layouts/modules/global-logo/index.vue`): `class="h-32px w-auto"`.
- Loading page (`trix/src/plugins/loading.ts` and `.js`): container `h-128px`, img `h-full w-auto object-contain`.

These are three different render contexts (backend schema / live Vue component / pre-mount HTML string) and cannot share one component; keep the same height-limited sizing rule across all three.

## Footer

The global footer default is controlled by theme settings:

```php
'footer' => [
    'visible' => false,
]
```

Do not hard-code footer visibility in Trix if backend theme config is meant to control it.

## Common Bugs

- Changing system title updates settings table but not login/loading/layout: `Setting::fetchThemeConfig()` is not treating `theme.*` as authoritative, or a stale standalone `appTitle`/`app_title` row is overriding it, or `formUi()` reads via `fetchValue('theme')` instead of `fetchThemeConfig()`.
- Browser title updates only after login: public config endpoint and entry injection differ.
- Footer still shows `Copyright © 2024 Thinkrix Admin`: backend default or frontend cached theme settings still expose footer visibility/text.
- Loading page shows stale title: cached `themeSettings` or backend config fallback is not updated.
