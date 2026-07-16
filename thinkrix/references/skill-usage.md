# Using This Skill Outside A Workspace

This skill is portable. Copy the entire `thinkrix` folder to another agent's skill directory or pass the folder as context to another large model.

## Codex Installation

To let Codex auto-discover it, copy this folder:

```text
thinkrix
```

to:

```text
$CODEX_HOME/skills/thinkrix
```

When `CODEX_HOME` is not set, use the client's documented skills directory, commonly `~/.codex/skills/thinkrix`.

## Minimal Prompt For Other Models

Use a prompt like this for clients that do not auto-discover skills:

```text
Use the Thinkrix skill at <path>/thinkrix. Read SKILL.md first, then only the reference files relevant to the task. Help modify/debug/explain Thinkrix code while preserving framework-specific patterns and validation rules.
```

## Updating The Skill

When Thinkrix adds a major capability:

1. Put high-level routing instructions in `SKILL.md`.
2. Put detailed examples in a reference file.
3. Keep references one level below `SKILL.md`.
4. Run the Codex skill validator when available.
5. Remove obsolete examples, especially config shapes that are no longer supported.
