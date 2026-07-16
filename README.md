# Trix Ecosystem Skills

This directory contains portable skills for the Trix ecosystem:

- `lartrix`: Laravel admin package and Laravel host apps using Lartrix.
- `thinkrix`: ThinkPHP admin package and ThinkPHP host apps using Thinkrix.
- `trix`: shared Vue 3 admin frontend.
- `vschema-ui`: Vue 3 JSON Schema renderer consumed by Trix.

Each skill can be installed independently by copying its folder to a model client's skills directory. The `agents/openai.yaml` files are OpenAI/Codex UI metadata; other clients can ignore them and read `SKILL.md` plus the relevant `references/` files.

## Codex Installation

Install one skill:

```powershell
powershell -ExecutionPolicy Bypass -File skills/scripts/install-codex.ps1 -Skill lartrix
```

Install all skills:

```powershell
powershell -ExecutionPolicy Bypass -File skills/scripts/install-codex.ps1 -Skill all
```

On Unix-like systems:

```bash
sh skills/scripts/install-codex.sh lartrix
sh skills/scripts/install-codex.sh all
```

By default, scripts install into `$CODEX_HOME/skills` when `CODEX_HOME` is set, otherwise `~/.codex/skills`. Pass a target directory when a client uses a different path.

## Other Model Clients

For clients with skill support, copy the desired skill folder as-is. For clients without skill support, attach or reference the folder and ask the model to read:

1. `SKILL.md`
2. only the task-relevant files under `references/`

Minimal prompt:

```text
Use the skill at <path>/<skill-name>. Read SKILL.md first, then load only the reference files relevant to the task.
```

## Versioning

`skills.json` is the distribution manifest. Update it when a skill changes materially, and publish either individual skill folders or the whole `skills/` directory as a release archive.

## Portability Notes

- Commands in references use native tools such as `php`, `pnpm`, and `powershell`.
- If a local workspace requires an output wrapper such as `rtk`, prefix the listed commands locally.
- Repository-specific paths are examples of ownership boundaries, not required absolute paths.
- Keep each skill directory self-contained: `SKILL.md`, `agents/openai.yaml`, and optional `references/`.
