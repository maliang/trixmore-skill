# Validation

Run commands from `vschema-ui/`. In workspaces that require an output filter such as `rtk`, prefix the same commands with that tool; otherwise use the commands exactly as shown.

## Core Checks

```bash
pnpm test -- <src/path-or-pattern>
pnpm typecheck
pnpm test
pnpm build
```

Use `pnpm docs:build` when documentation changes.
Use `pnpm lint` only when lint dependencies and config are present. `test:coverage` requires the configured coverage provider dependency to be installed.

## Release Sensitivity

The package publishes `dist` and declarations. Before release-related work, run:

```bash
pnpm prepublishOnly
```

Report any skipped checks and why they could not run.
