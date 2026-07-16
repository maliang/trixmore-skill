# Schema UI And CRUD Pages

Lartrix renders backend pages through JSON schema consumed by Trix and `vschema-ui`.

## Core Locations

- Controllers: `lartrix/src/Controllers`
- Schema components: `lartrix/src/Schema/Components`
- Actions: `lartrix/src/Schema/Actions`
- Business components: `CrudPage`, `DataTable`, `OptForm`, `OneImgUp`

## Common Pattern

For ordinary create/read/update/delete pages, start with a controller that extends `Lartrix\Controllers\CrudController`. Configure the model, resource name, list/form schema, permissions, query hooks, and lifecycle hooks there before writing a custom controller.

Controller `listUi()` methods usually return:

```php
return success($schema->build());
```

Use PHP schema builders for pages rendered by JSON renderer. Do not implement static Vue pages for admin CRUD unless the existing feature already uses Vue.

Use a plain controller only when the workflow is not standard CRUD, for example multi-step actions, external callbacks, streaming responses, or custom domain endpoints that do not fit the `CrudController` action model.

## Laravel Data Access

Use Laravel Eloquent and collections:

- `Model::query()`
- `with`, `withCount`, `whereHas`
- casts and accessors on Eloquent models
- resources/arrays for response shaping

Do not copy ThinkORM relation signatures or ThinkPHP request/response patterns.

## Upload Fields

For single-image settings such as logo, prefer the established `OneImgUp` business component when present. It should bind to a model path such as `formData.logo` and use the authenticated upload endpoint.

## JSON Action Pitfall

Some JSON action `args` only evaluate top-level template strings. Avoid passing nested objects containing `{{ ... }}` unless the renderer path explicitly recurses. Prefer:

```php
['call' => '$methods.$theme.updateSite', 'args' => ['{{ formData.appTitle }}', '{{ formData.logo }}']]
```

over an object with unevaluated nested templates.
