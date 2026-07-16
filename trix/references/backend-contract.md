# Backend Contract

Use this reference for backend-injected config, API response parsing, auth, uploads, routes, menus, badges, notifications, and Lartrix/Thinkrix parity.

## Source Areas

- `src/config`: backend-injected config, response formats, JSON renderer config.
- `src/service`: request adapter, schema APIs, notifications, realtime service, audio unlock behavior.
- `src/router`: route generation and guards.
- `src/store`: auth, tabs, app state, menu badges, theme.
- `src/plugins/json-renderer.ts`: vschema-ui registration, Naive UI components, auth interceptors, model adapters.
- `src/components/json` and `src/hooks/json`: dynamic pages, schema loading, methods, error states.

## Compatibility Rules

Lartrix and Thinkrix may implement APIs differently, but Trix should receive compatible payloads:

- API response status/message/data shape should be normalized by shared request code or backend config.
- Auth tokens and upload headers should flow through shared helpers, not component-local storage reads.
- Menu rows become Vue routes through route metadata such as `schemaSource`, `badge`, `permissions`, `hideInMenu`, and `keepAlive`.
- Realtime, notification badges, and header items should use the same frontend payload shape across backends.

## Modes

Use explicit project scripts:

- `pnpm dev` and `pnpm build:test` use test mode.
- `pnpm build` uses prod mode.

Do not assume Vite's default `production` mode is the intended app mode.
