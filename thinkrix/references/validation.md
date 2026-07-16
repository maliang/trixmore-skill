# Validation And Resource Sync

## PHP Validation

From `lartrix-think/`:

```bash
php -l src/Controllers/SystemController.php
php -l src/Controllers/AuthController.php
php -l src/Controllers/MenuController.php
php -l src/Models/Menu.php
php tests/core_regression.php
php tests/runtime_regression.php
```

Pick files relevant to the change. Add new `core_regression.php` assertions for fragile porting rules and critical integration contracts.

From `lartrix/`, run PHP lint on changed files. The package may not have local `vendor/bin/phpunit`; report when PHPUnit cannot be run.

## Frontend Tests And Build

From `trix/`:

```bash
cmd /c node_modules\.bin\vitest.CMD --config vitest.config.ts run <tests>
cmd /c node_modules\.bin\vite.CMD --config vite.config.ts build --mode prod
```

Common focused tests:

- notification realtime: `test/services/notification-realtime.test.ts`
- notification store: `test/store/notification.test.ts`
- menu badges: `test/store/menu-badge.test.ts`
- route conversion: `test/store/route-shared.test.ts`

## Sync Built Assets

Do not manually edit built admin assets. After building Trix, copy `trix/dist` into package resources and remove stale hashed assets.

PowerShell pattern:

```powershell
$workspace=(Resolve-Path '..').Path
$src=(Resolve-Path 'dist').Path
$dst=(Resolve-Path '..\lartrix-think\resources\admin').Path
if (-not $src.StartsWith($workspace) -or -not $dst.StartsWith($workspace)) { throw 'Path check failed' }
Copy-Item -Path (Join-Path $src '*') -Destination $dst -Recurse -Force
$srcAssets=(Resolve-Path 'dist\assets').Path
$dstAssets=(Resolve-Path '..\lartrix-think\resources\admin\assets').Path
if (-not $srcAssets.StartsWith($workspace) -or -not $dstAssets.StartsWith($workspace)) { throw 'Asset path check failed' }
$srcNames=Get-ChildItem -LiteralPath $srcAssets -File | ForEach-Object Name
Get-ChildItem -LiteralPath $dstAssets -File | Where-Object { $srcNames -notcontains $_.Name } | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
```

If syncing into `lartrix/resources/admin`, use the same principle and verify the destination.

## Reporting

Final summaries should include:

- changed layer(s): Thinkrix backend, Trix frontend, Lartrix parity
- migrations/config commands required
- tests/builds run
- tests not run and why
