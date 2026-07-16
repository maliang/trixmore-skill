# Validation, Build, And Resource Sync

Use this reference before claiming Lartrix work is complete.

## PHP Checks

Run focused PHP lint for touched files:

```bash
php -l src/Controllers/SystemController.php
php -l src/Commands/InstallCommand.php
php -l tests/core_regression.php
```

Run package regression checks when relevant:

```bash
php tests/core_regression.php
```

If a host app is available and the change affects Laravel runtime behavior, run the relevant artisan command or route manually in the host app.

## Trix Checks

For frontend source changes:

```bash
npm run test -- <focused pattern>
npm run build
```

Then sync `trix/dist` into `lartrix/resources/admin`. Only sync into Thinkrix too when the frontend behavior is shared.

## Git Hygiene

The workspace may have unrelated dirty files. Do not revert user changes. Report validation that passed and validation that could not run.
