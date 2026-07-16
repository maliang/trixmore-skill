# Validation

Run commands from `trix/`. In workspaces that require an output filter such as `rtk`, prefix the same commands with that tool; otherwise use the commands exactly as shown.

## Core Checks

```bash
pnpm test -- <focused-pattern>
pnpm typecheck
pnpm test
pnpm build
pnpm build:test
```

Use `pnpm docs:build` when documentation changes.

The lint script runs `eslint . --fix`, so inspect diffs after running it.

## Syncing Built Assets

After a successful build, sync `trix/dist` into:

- `lartrix/resources/admin` when Lartrix should ship the change.
- `lartrix-think/resources/admin` when Thinkrix should ship the change.

Report which packages received synced assets.

If the consuming repository provides a frontend-sync script, use it when both Lartrix and Thinkrix should receive the same build. Use package-specific scripts only when the desired sync scope is narrower.
