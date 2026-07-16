# Laravel Modules

Use this reference when working on Lartrix modules.

## Principle

Lartrix should take advantage of Laravel and `nwidart/laravel-modules`. Do not force Thinkrix's filesystem-module approach into Lartrix.

## Preferred Module Shape

Use module-local Laravel conventions:

- `Modules/Name/Providers/*ServiceProvider.php`
- `Modules/Name/Config/config.php`
- `Modules/Name/Routes/web.php` and `api.php`
- `Modules/Name/Database/Migrations`
- `Modules/Name/lang`
- `Modules/Name/composer.json` when merge-plugin is used
- `Modules/Name/Database/Seeders/NameDatabaseSeeder.php` for module-owned permissions and menus

## Required Seeder Ownership

Module menus and permissions must live in the module's Seeder. Do not put new module menus or permissions in `module.json`, module config, service providers, migrations, Lartrix core seeders, or host-application seeders.

Lartrix source may still support `module.json` menu or permission registration for compatibility with older modules. Treat that as legacy compatibility, not a new-module convention. When a module uses the tree Seeder convention, keep `module.json` `menus` and `permissions` empty or absent to avoid dual sources drifting.

Both definitions must be trees using `children`, and both must be inserted recursively. The module Seeder must run permission seeding before menu seeding because menu rows can reference permission names.

Required invariants:

- Use `name + guard_name` as the idempotent key.
- Read the guard from `config('lartrix.guard', 'admin')`.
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

namespace Modules\Order\Database\Seeders;

use Illuminate\Database\Seeder;
use Lartrix\Models\Menu;
use Lartrix\Models\Permission;

class OrderDatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->seedTree(Permission::class, $this->permissions());
        $this->seedTree(Menu::class, $this->menus());
    }

    private function seedTree(string $model, array $nodes, ?int $parentId = null): void
    {
        $guard = config('lartrix.guard', 'admin');

        foreach ($nodes as $node) {
            $children = $node['children'] ?? [];
            unset($node['children']);

            $data = array_merge($node, [
                'guard_name' => $guard,
                'module' => 'Order',
                'parent_id' => $parentId,
            ]);

            $record = $model::query()->updateOrCreate(
                ['name' => $data['name'], 'guard_name' => $guard],
                $data
            );

            $this->seedTree($model, $children, (int) $record->getKey());
        }
    }

    private function permissions(): array
    {
        return [[
            'name' => 'order', 'title' => '订单管理', 'sort' => 100,
            'children' => [[
                'name' => 'order.orders', 'title' => '订单列表', 'sort' => 10,
                'children' => [
                    ['name' => 'order.orders.list', 'title' => '查看订单', 'sort' => 10],
                    ['name' => 'order.orders.update', 'title' => '编辑订单', 'sort' => 20],
                ],
            ]],
        ]];
    }

    private function menus(): array
    {
        return [[
            'name' => 'order', 'path' => '/order', 'title' => '订单管理',
            'icon' => 'mdi:receipt-text', 'order' => 100, 'redirect' => '/order/orders',
            'children' => [[
                'name' => 'order.orders', 'path' => '/order/orders', 'title' => '订单列表',
                'icon' => 'mdi:format-list-bulleted', 'order' => 10,
                'permissions' => ['order.orders.list'], 'use_json_renderer' => true,
                'schema_source' => '/order/orders/ui',
            ]],
        ]];
    }
}
```

Keep the public menu payload compatible with Trix route expectations:

- `name`
- `path`
- `title`
- `icon`
- `order`
- `use_json_renderer`
- `schema_source`
- `badge`

When comparing with Thinkrix, align the menu shape, not the module loading implementation.

## Provider Behavior

Prefer service providers to register config, routes, translations, migrations, and custom header items. Providers may register module Seeders with the framework, but must not create menu or permission rows themselves. Avoid global scans if Laravel provider registration or nwidart APIs can express the same behavior.
