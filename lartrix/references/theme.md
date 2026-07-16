# Theme And Site Settings

Use this reference for app title, logo, loading page, footer, and remote theme settings.

## Canonical Keys

Use `appTitle`, not `app_title`, for public theme config and frontend payloads.

Common keys:

- `theme.appTitle`
- `theme.logo`
- `theme.footer.visible`
- `copyright`

Legacy database keys may be read as fallback, but new writes should use `appTitle`.

## Entry Config

`SystemController::entry()` injects `window.__LARTRIX_CONFIG__`. Keep this payload frontend-safe and minimal. It should include title/logo/language/realtime values required before login.

## Immediate UI Update

When settings are saved from schema UI, update the Trix theme store immediately with `$methods.$theme` so the menu title/logo changes without refreshing.

Avoid nested object templates in `call.args`; pass top-level strings or use a helper that evaluates state at runtime.

## Logo Paths

Do not prepend the admin path to uploaded logo URLs. The menu top logo and loading logo should display the stored path as-is.
