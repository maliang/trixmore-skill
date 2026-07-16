# Version, Commit, Tag, And Push

Use this reference when releasing `trix`, `lartrix`, and `lartrix-think`.

## Version Files

- `trix/package.json`
- `lartrix/composer.json`
- `lartrix-think/composer.json`

Patch release pattern used in this workspace:

- `trix`: `1.0.x`
- `lartrix`: `1.0.x`
- `lartrix-think`: `1.0.x`

Check existing tags before picking the next version:

```bash
git tag --list v1.0.33
```

## Release Checklist

1. Confirm working tree changes are intended.
2. Update version fields.
3. Run focused tests and builds:
   - Trix Vitest tests for changed behavior.
   - Trix production build.
   - Thinkrix PHP lint and regression scripts.
   - Lartrix PHP lint for changed files.
4. Sync `trix/dist` into package `resources/admin` directories when frontend changed.
5. Publish assets into each host app's `public/admin` (clean publish): `php think thinkrix:publish` and, for Lartrix, `php artisan lartrix:publish-assets`. Both delete the existing target before copying, clearing stale hashed assets.
6. Stage all intended files.
7. Commit with a concise feature/release summary.
8. Create an annotated tag.
9. Push branch and tags.

## Commit Style

Use direct release commits, for example:

```text
feat(notification): support badge and behavior config

Release thinkrix 1.0.23.

Summary:
- Add menu badge migration and route metadata
- Add global notification realtime config
- Add realtime behavior action config
- Sync latest Trix admin assets

Confidence: high
Scope-risk: moderate
```

## Commands

```bash
git add -A
git commit -m "feat(...): ..."
git tag -a v1.0.23 -m "thinkrix v1.0.23" -m "Summary: ..."
git push --follow-tags origin master
```

When working under restricted sandboxing, git index writes, tag creation, and push usually require escalated permissions.

## Final Release Report

Report:

- old -> new version for each package
- tag name
- commit hash
- key changes
- validation commands that passed
- any verification gaps
