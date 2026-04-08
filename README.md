# video-localization-pipeline-skill

Open-source skill package for running, inspecting, and debugging multilingual video localization pipelines.

This repository packages the `video-localization-pipeline` skill as a standalone distribution repo so it can be versioned, shared, and installed independently of a specific local Codex setup.

## Overview

The skill is designed for repositories that already expose a dubbing or localization workflow with script entry points, generated subtitle and audio artifacts, and a `workspace/` directory for intermediate outputs.

It is intentionally broader than a single language pair. The reference implementation happens to be Chinese-to-English, but the skill naming and triggering are designed for multilingual localization workflows in general.

## What This Skill Helps With

- Run a repo's existing dubbing pipeline with `scripts.process_single` or `scripts.process_batch`
- Enable source-voice cloning with `--voice-clone`
- Tighten subtitle-to-speech timing with `--line-sync`
- Inspect `workspace/` artifacts such as `zh.srt`, `en.srt`, `voiceover.wav`, and `manifest.json`
- Debug short timing windows with `scripts.debug_alignment`

## Platform Support

| Platform | Install Model | Default Skill Root | Notes |
| --- | --- | --- | --- |
| Codex | Skill directory | `${CODEX_HOME:-$HOME/.codex}/skills` | Default target for the bundled installer |
| Claude Code | Skill directory | `${CLAUDE_HOME:-$HOME/.claude}/skills` | Supports both user-level and project-level installs |
| OpenClaw | Skill directory | `${OPENCLAW_HOME:-$HOME/.openclaw}/skills` | Uses the same packaged skill folder layout |
| opencode | Skill directory plus config registration | `${OPENCODE_HOME:-$HOME/.config/opencode}/skills` | Installer also updates `opencode.json -> skills.paths` |

This package is not an Anthropic-style Claude plugin manifest and it is not an opencode npm plugin. On all supported platforms, the artifact being distributed is the skill folder itself.

## Quick Start

Install for the platform you are using:

```bash
./scripts/install.sh --platform codex
./scripts/install.sh --platform claude
./scripts/install.sh --platform openclaw
./scripts/install.sh --platform opencode
```

Then invoke it in a compatible repo with:

```text
Use $video-localization-pipeline to generate localized versions of a video, inspect manifest outputs, or debug line-sync timing in a video localization repo.
```

## Install Matrix

The bundled installer supports all four targets.

### Codex

```bash
./scripts/install.sh --platform codex
```

Default destination:

```bash
${CODEX_HOME:-$HOME/.codex}/skills/video-localization-pipeline
```

### Claude Code

User-level install:

```bash
./scripts/install.sh --platform claude
```

Default destination:

```bash
${CLAUDE_HOME:-$HOME/.claude}/skills/video-localization-pipeline
```

Project-level install:

```bash
./scripts/install.sh --platform claude --target-root /path/to/repo/.claude/skills
```

### OpenClaw

```bash
./scripts/install.sh --platform openclaw
```

Default destination:

```bash
${OPENCLAW_HOME:-$HOME/.openclaw}/skills/video-localization-pipeline
```

### opencode

```bash
./scripts/install.sh --platform opencode
```

Default destination:

```bash
${OPENCODE_HOME:-$HOME/.config/opencode}/skills/video-localization-pipeline
```

For opencode, the installer also updates:

```bash
${OPENCODE_HOME:-$HOME/.config/opencode}/opencode.json
```

It ensures the chosen skills root is present in `skills.paths`.

### Copy Instead Of Symlink

Append `--copy` on any platform if you prefer a physical copy:

```bash
./scripts/install.sh --platform codex --copy
```

### Manual Install

If you do not want to use the installer, place the `video-localization-pipeline/` folder into the target platform's skills directory manually.

For opencode, also make sure the parent skills directory is listed in:

```bash
${OPENCODE_HOME:-$HOME/.config/opencode}/opencode.json
```

under:

```json
{
  "skills": {
    "paths": [
      "/absolute/path/to/skills"
    ]
  }
}
```

## Usage

Typical requests that should trigger this skill:

- "Run this video through the localization pipeline"
- "Generate an English or Japanese localized version of this video"
- "Use voice clone for this speaker"
- "The timing is off; debug only the first few lines"
- "Inspect the manifest and tell me what TTS mode actually ran"

## Target Repo Expectations

The skill assumes the active repository contains a pipeline close to this shape:

- `config.yaml`
- `scripts/process_single.py`
- `scripts/process_batch.py`
- `scripts/debug_alignment.py`
- `src/pipeline.py`
- `workspace/`

If the current repo does not match this shape, the skill should first locate the correct repo root or decline to use repo-specific commands.

## Repository Layout

```text
.
├── README.md
├── LICENSE
├── scripts/
│   └── install.sh
└── video-localization-pipeline/
    ├── SKILL.md
    ├── agents/openai.yaml
    ├── assets/
    └── references/
```

The skill itself lives entirely inside `video-localization-pipeline/`. Repository-level files are only for publishing, installation, and maintenance.

## Notes For Publishing

- Keep the skill folder itself clean and Codex-facing.
- Put repository-level docs and tooling at the repo root, not inside the skill folder.
- Update `video-localization-pipeline/agents/openai.yaml` if the display name, prompt, or branding changes.
- Revalidate the skill after edits if you have access to the Codex skill validation tooling.
- For Claude Code support, keep treating this package as a skill install, not a plugin manifest.
- For opencode support, keep the installer aligned with `opencode.json` `skills.paths` behavior.
