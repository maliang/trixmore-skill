# Modules

Thinkrix modules are the ThinkPHP counterpart to Lartrix module workflows. Keep public module metadata compatible with Lartrix where possible, but implement with ThinkPHP and ThinkORM APIs.

## Commands

Common commands:

```bash
php think thinkrix:module-list
php think thinkrix:module-make <Name>
php think thinkrix:module-enable <Name>
php think thinkrix:module-disable <Name>
php think thinkrix:module-delete <Name>
php think thinkrix:module-install <Name>
php think thinkrix:module-uninstall <Name>
php think thinkrix:module-migrate <Name>
php think thinkrix:module-seed <Name>
php think thinkrix:module-route-list <Name>
php think thinkrix:module-publish-config <Name>
```

## Loading

Service registration is in `lartrix-think/src/ThinkrixService.php`.

Module discovery/loading uses:

- `Thinkrix\Support\ModuleLoader`
- `Thinkrix\Services\ModuleService`
- module commands under `src/Commands/Module`

Do not glob-load every module unconditionally when enabled/disabled state should be respected.

## Required Seeder Ownership

Module menus and permissions must live in the module's Seeder under:

```text
<Module>/database/seeders/
```

Run it with:

```bash
php think thinkrix:module-seed Audit
```

Do not put new module menus or permissions in `module.json`, module config, service providers, migrations, Thinkrix core seeders, or host-application seeders. `module.json` may describe package metadata, but it is not the source of truth for menus or permissions.

Thinkrix source may still support `module.json` menu or permission registration for compatibility with older modules. Treat that as legacy compatibility, not a new-module convention. When a module uses the tree Seeder convention, keep `module.json` `menus` and `permissions` empty or absent to avoid dual sources drifting.

Both definitions must be trees using `children`, and both must be inserted recursively. The module Seeder must run permission seeding before menu seeding because menu rows can reference permission names.

Required invariants:

- Use `name + guard_name` as the idempotent key.
- Read the guard from `config('thinkrix.guard', 'admin')`.
- Resolve models from config when available, for example `config('thinkrix.models.menu', \Thinkrix\Models\Menu::class)`.
- Write `module`, `guard_name`, and computed `parent_id` on every node, and make those computed values override node input.
- Create or update a parent before recursing into `children`.
- Rerunning the Seeder must update existing nodes without duplicates.
- Keep all module permissions under one module permission root and all menus under one module menu root.
- Match `module` exactly to the identifier used by module uninstall cleanup.
- Upsert does not delete old nodes removed from the tree. Renames or removals need explicit cleanup, and permission removal must account for role/user associations.

## Tree Seeder Pattern

Use one module Seeder or module-local permission/menu Seeders called by the module database Seeder:

```php
<?php

use think\migration\Seeder;

class AuditDatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->seedTree($this->permissionModel(), $this->permissions());
        $this->seedTree($this->menuModel(), $this->menus());
    }

    private function seedTree(string $model, array $nodes, ?int $parentId = null): void
    {
        $guard = config('thinkrix.guard', 'admin');

        foreach ($nodes as $node) {
            $children = $node['children'] ?? [];
            unset($node['children']);

            $record = $model::where('name', $node['name'])
                ->where('guard_name', $guard)
                ->find();

            $data = array_merge($node, [
                'guard_name' => $guard,
                'module' => 'Audit',
                'parent_id' => $parentId,
            ]);

            if ($record) {
                $record->save($data);
            } else {
                $record = $model::create($data);
            }

            $this->seedTree($model, $children, (int) $record->id);
        }
    }

    private function permissionModel(): string
    {
        return config('thinkrix.models.permission', \Thinkrix\Models\Permission::class);
    }

    private function menuModel(): string
    {
        return config('thinkrix.models.menu', \Thinkrix\Models\Menu::class);
    }

    private function permissions(): array
    {
        return [[
            'name' => 'audit', 'title' => '审核管理', 'sort' => 100,
            'children' => [[
                'name' => 'audit.tasks', 'title' => '待审任务', 'sort' => 10,
                'children' => [
                    ['name' => 'audit.tasks.list', 'title' => '查看待审任务', 'sort' => 10],
                    ['name' => 'audit.tasks.review', 'title' => '审核任务', 'sort' => 20],
                ],
            ]],
        ]];
    }

    private function menus(): array
    {
        return [[
            'name' => 'audit', 'path' => '/audit', 'title' => '审核管理',
            'icon' => 'mdi:clipboard-check-outline', 'order' => 100,
            'redirect' => '/audit/tasks',
            'children' => [[
                'name' => 'audit.tasks', 'path' => '/audit/tasks', 'title' => '待审任务',
                'icon' => 'mdi:clipboard-text-clock-outline', 'order' => 10,
                'permissions' => ['audit.tasks.list'], 'use_json_renderer' => true,
                'schema_source' => '/audit/tasks?action_type=list_ui',
                'requires_auth' => true,
            ]],
        ]];
    }
}
```

Use ThinkORM methods such as `where()->find()`, `create()`, and `save()`. Do not use Laravel `updateOrCreate()`.

## Menu Route Metadata

Menu rows become Trix route records via `Menu::toMenuRoute()`. Add new frontend-facing route features under `meta`, for example:

```php
$meta['badge'] = $this->badge;
```

Use database column names in the Seeder. `Menu::toMenuRoute()` converts them to Trix route meta such as `schemaSource`, `hideInMenu`, and `badge`.

Module install/uninstall should manage:

- menus in `admin_menus`
- permissions in `permissions`
- migrations/seeds
- module state metadata

Menus and permissions must carry `module` so uninstall can remove only module-owned rows.
