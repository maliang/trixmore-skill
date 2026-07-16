# Release, Version, Commit, And Tags

Use this reference when the user asks to bump versions, summarize changes, commit, push, or tag Lartrix.

## Before Release

1. Check `git status`.
2. Review diffs for Lartrix, Trix, and any synced assets involved.
3. Run focused validation from `validation.md`.
4. Update version metadata only where Lartrix stores it.

## Commit And Tag

Keep commits scoped by project when possible. If the user asks to release multiple packages, commit/tag each repository from its own working directory.

Use concise summaries that mention user-visible changes, migrations/config implications, and validation.

## Push

Pushing requires network/remote access. If a sandbox approval is needed, request it with a precise reason.
