# Schema UI And CRUD Pages

Thinkrix renders backend pages through JSON schema consumed by Trix and `vschema-ui`.

## Core Classes

- Components: `lartrix-think/src/Schema/Components`
- Actions: `lartrix-think/src/Schema/Actions`
- Business components:
  - `CrudPage`
  - `DataTable`
  - `OptForm`
  - `OneImgUp` (single-image upload, pure schema composition)

Typical imports:

```php
use Thinkrix\Schema\Components\NaiveUI\{Button, Input, Select, SwitchC, Tag, Space, Popconfirm};
use Thinkrix\Schema\Components\Business\{CrudPage, OptForm, OneImgUp};
use Thinkrix\Schema\Actions\{SetAction, CallAction, FetchAction, IfAction};
```

## CrudPage Pattern

For ordinary create/read/update/delete pages, start with a controller that extends `Thinkrix\Controllers\CrudController`. Configure the model, resource name, list/form schema, permissions, query hooks, and lifecycle hooks there before writing a custom controller.

Controller `listUi()` usually returns:

```php
return success($schema->build());
```

A common structure:

```php
$form = OptForm::make('formData')->fields([...]);

$schema = CrudPage::make(__t('menu.title'))
    ->apiPrefix('/menus')
    ->apiParams(['action_type' => 'all'])
    ->columns([...])
    ->pagination(false)
    ->tree()
    ->data([...])
    ->methods([...])
    ->modal('form', '{{ editingId ? "Edit" : "Create" }}', $form);
```

Use a plain controller only when the workflow is not standard CRUD, for example multi-step actions, external callbacks, streaming responses, or custom domain endpoints that do not fit the `CrudController` action model.

## Expression Rules

Frontend expressions use `{{ ... }}`. Avoid nested template braces such as:

```php
->page('{{ page }}') // bad if helper already wraps/handles expressions
```

For table row scoped values, use `slotData.row`.

Do not call frontend `__t()` inside row slot expressions from PHP-generated schema. Translate labels in PHP and inject JS-safe strings if needed.

## Tree Tables

For menu and permission tree pages:

- Return nested `children`.
- Use `->tree()`.
- Disable pagination if the whole tree should display.
- Keep `childrenField` consistent for tree selects.

## Status/Boolean Display

Naive `Tag` slots are common:

```php
Tag::make()
    ->props([
        'type' => "{{ slotData.row.status ? 'success' : 'error' }}",
        'size' => 'small',
    ])
    ->children(["{{ slotData.row.status ? {$enabledLabel} : {$disabledLabel} }}"]);
```

Prepare `$enabledLabel`/`$disabledLabel` with a JS string escaping helper when available.

## Single-Image Upload (OneImgUp)

`OneImgUp` is a pure-schema single-image uploader (composed from `Upload` + `Image` + `Html` + `Icon`; no dedicated Vue component). It binds an image URL string to a model path.

```php
use Thinkrix\Schema\Components\Business\OneImgUp;

$uploadAction = '/' . trim((string) config('thinkrix.api_prefix', 'api/admin'), '/') . '/upload/image';

FormItem::make()->label(__t('system.setting.form.logo_url'))->children([
    OneImgUp::make('formData.logo')
        ->action($uploadAction)
        ->size(120)          // or ->size(200, 120) / ->width() / ->height() / ->fullWidth()
        ->mode('replace'),   // 'replace' (default) or 'preview'
]);
```

Key options:

- `mode('replace')` (default): click the image to re-upload; hover shows a small delete icon top-right.
- `mode('preview')`: uses naive-ui native `image-card` hover overlay (eye preview + trash delete); delete then re-upload. Size is overridden via a scoped `<style>`.
- `size/width/height/fullWidth`, `objectFit`, `radius`.
- Empty-state placeholder: default plus icon, or `placeholderText('...')`, or `placeholder($node)`; `plusIconSize(int)` overrides the auto-scaled icon size.
- `afterUpload([...])` appends actions after the URL is written (e.g. `$methods.$theme.updateSite`).

The回显 image is centered at the configured size (flex-center container + `object-fit`). The backend upload endpoint returns `success(['url' => ...])`, so the URL lives at `data.url`.

## Date/Time Pickers (modelAdapters)

naive-ui `NTimePicker`/`NDatePicker` require `value` to be a timestamp or `null`. Binding a string (e.g. `"09:00:00"`) or empty string via `model` makes date-fns throw `RangeError: Invalid time value`.

This is solved generically by `vschema-ui`'s `modelAdapters` config (a component-name -> binding map). The naive-ui policy is registered in Trix, **not** in vschema-ui core:

```ts
// trix/src/plugins/json-renderer.ts
createVSchemaPlugin({
  modelAdapters: {
    NTimePicker: { prop: 'formatted-value', event: 'onUpdate:formattedValue', emptyValue: null, when: v => typeof v === 'string' || v == null },
    NDatePicker: { prop: 'formatted-value', event: 'onUpdate:formattedValue', emptyValue: null, when: v => typeof v === 'string' || v == null },
  },
});
```

Backend schema stays simple:

```php
TimePicker::make()->model('formData.time')->format('HH:mm:ss');
```

The stored string must match the component `format`/`value-format` (default `HH:mm:ss` for TimePicker). Do not re-introduce hardcoded component names into `vschema-ui/src/renderer/Renderer.ts`; add new component policies to the Trix `modelAdapters` map. The `ModelAdapter` shape (`prop`/`event`/`emptyValue`/`when`) is documented in `vschema-ui/docs/api/config.md`.

## Icon Sizing

`Icon` and `SvgIcon` render iconify icons (`1em`), so a raw `size` attribute is ignored. The PHP builders map `->size()` to the working target:

- `Icon` (`@iconify/vue`): `->size()` -> `width` + `height` props; `->color()` -> `color` prop.
- `SvgIcon` (Trix wrapper, forwards only `class`/`style`): `->size()` -> `font-size` in `style`; `->color()` -> `color` in `style`.

Just call `->size(n)->color('#999')`; do not pass a bare `size` prop expecting it to resize the SVG.
