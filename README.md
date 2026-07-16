# Trixmore Skills

This repository contains portable skills for the Trix ecosystem:

- `lartrix`: Laravel admin package and Laravel host apps using Lartrix.
- `thinkrix`: ThinkPHP admin package and ThinkPHP host apps using Thinkrix.
- `trix`: shared Vue 3 admin frontend.
- `vschema-ui`: Vue 3 JSON Schema renderer consumed by Trix.

Each skill can be installed independently by copying its folder to a model client's skills directory. The `agents/openai.yaml` files are OpenAI/Codex UI metadata; other clients can ignore them and read `SKILL.md` plus the relevant `references/` files.

## Repository Layout

The repository root is the skill distribution root:

```text
trixmore-skill/
├── lartrix/
├── thinkrix/
├── trix/
├── vschema-ui/
├── scripts/
├── README.md
└── skills.json
```

## Codex Installation

Clone first:

```bash
git clone https://github.com/maliang/trixmore-skill.git
cd trixmore-skill
```

Install one skill:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/install-codex.ps1 -Skill lartrix
```

Install all skills:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/install-codex.ps1 -Skill all
```

On Unix-like systems:

```bash
sh scripts/install-codex.sh lartrix
sh scripts/install-codex.sh all
```

By default, scripts install into `$CODEX_HOME/skills` when `CODEX_HOME` is set, otherwise `~/.codex/skills`. Pass a target directory when a client uses a different path.

## Direct GitHub Installation

Without cloning the repository first, download the installer script from GitHub and run it.

PowerShell:

```powershell
$installer = Join-Path $env:TEMP "install-trixmore-skill.ps1"
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/maliang/trixmore-skill/main/scripts/install-from-github.ps1" -OutFile $installer
powershell -ExecutionPolicy Bypass -File $installer -Skill all
```

Unix-like systems:

```bash
curl -fsSL https://raw.githubusercontent.com/maliang/trixmore-skill/main/scripts/install-from-github.sh | sh -s -- all
```

These scripts download the GitHub archive into a temporary directory, then run the local installer from the archive.

After cloning, the same installer can be run locally:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/install-from-github.ps1 -Skill all
```

```bash
sh scripts/install-from-github.sh all
```

## Other Model Terminals

For clients with native skill support, copy the desired skill folder as-is into that client's documented skill directory:

```text
lartrix/
thinkrix/
trix/
vschema-ui/
```

For clients without native skill support, attach or reference the folder and ask the model to read:

1. `SKILL.md`
2. only the task-relevant files under `references/`

Minimal prompt:

```text
Use the skill at <path>/<skill-name>. Read SKILL.md first, then load only the reference files relevant to the task.
```

### Client Notes

- **Codex / OpenAI clients**: use the installer scripts or copy folders into the Codex skills directory. `agents/openai.yaml` provides UI metadata.
- **Claude Code / Claude Desktop-style clients**: copy the skill folder into the client-supported skill or project-instruction location. If the client does not parse `agents/openai.yaml`, ignore it.
- **Cursor, Windsurf, Cline, Roo Code, Gemini CLI, Qwen Code, and similar terminals**: use the generic prompt pattern above, or copy the skill folders into the client's rule/instruction system if it has one.
- **Plain chat clients**: upload `SKILL.md` plus only the needed `references/` files to avoid excessive context.

## Versioning

`skills.json` is the distribution manifest. Update it when a skill changes materially, and publish either individual skill folders or the whole `skills/` directory as a release archive.

## Portability Notes

- Commands in references use native tools such as `php`, `pnpm`, and `powershell`.
- If a local workspace requires an output wrapper such as `rtk`, prefix the listed commands locally.
- Repository-specific paths are examples of ownership boundaries, not required absolute paths.
- Keep each skill directory self-contained: `SKILL.md`, `agents/openai.yaml`, and optional `references/`.
