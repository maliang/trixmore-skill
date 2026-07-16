# JSON Renderer Integration

Use this reference when a task mentions schema UI, JSON renderer actions, model adapters, uploads, auth tokens, CrudPage, DataTable, OptForm, or backend-generated pages.

## Boundaries

Trix integrates vschema-ui with the admin app. Keep application behavior here:

- component registration for Naive UI and app components
- model adapters for components such as date/time pickers
- auth-aware fetch and upload helpers
- route/menu metadata conversion
- backend response normalization
- app-level action helpers

vschema-ui should remain generic. Do not add Naive UI component names, Lartrix/Thinkrix API prefixes, storage key names, or admin-route assumptions to vschema-ui.

## Payload Compatibility

Backend menus and schema endpoints should produce payloads Trix can render consistently across Lartrix and Thinkrix:

- `path`, `name`, `title`, `icon`
- `meta` fields such as `schemaSource`, `badge`, `permissions`, `hideInMenu`, `keepAlive`
- JSON renderer fetch configs and actions
- upload request URLs and headers

When fixing a bug, prefer normalizing the integration layer in Trix over special-casing one backend in vschema-ui.

