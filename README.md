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

## Compatibility

- Best fit: repos that already have runnable localization or dubbing entry points and produce inspectable artifacts in a `workspace/` directory
- Expected commands: `scripts/process_single.py`, `scripts/process_batch.py`, and optionally `scripts/debug_alignment.py`
- Expected outputs: source and translated subtitles, synthesized or cloned voiceover audio, and a manifest-like run summary
- Language coverage: not limited to Chinese and English; the skill is intended for any source and target language pair that the underlying repo and models support
- Platform coverage: Codex, Claude Code, OpenClaw, and opencode, installed as a skill folder rather than as a standalone plugin package

## Non-goals

- This repo does not provide the localization engine itself; it packages instructions for operating a compatible repo
- It does not guarantee that any particular TTS, translation, or voice-cloning backend is installed or working in the target project
- It is not a generic video editor, subtitle authoring tool, or model-serving framework
- It does not normalize every possible repo layout; if a target repo diverges heavily from the expected shape, the skill should adapt cautiously or decline repo-specific actions
- It is not distributed as an Anthropic plugin manifest or an opencode npm plugin

## FAQ

### Can I install this on Claude Code?

Yes. Install it as a skill into `~/.claude/skills`, or into a repo-local `.claude/skills` directory if you want project-scoped behavior.

### Is this only for Chinese-to-English dubbing?

No. The reference workflow came from a Chinese-to-English pipeline, but the skill naming and instructions are intentionally broader. If the repo supports other language pairs, the skill should work with those too.

### Does this repository include the actual dubbing models?

No. The target repo is expected to provide the scripts, runtime, and model integrations. This repository only packages the skill and installation helpers.

### Why does opencode need extra configuration?

opencode discovers skills through `opencode.json -> skills.paths`. The installer updates that config so the installed skill directory can be found.

### When should I use `--line-sync`?

Use it when subtitle-to-speech timing is drifting because TTS chunks are being merged too aggressively. It trades some speed for tighter per-line alignment.

## Repository Layout

```text
.
├── RELEASE_CHECKLIST.md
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

## Release Process

Use [RELEASE_CHECKLIST.md](./RELEASE_CHECKLIST.md) before publishing a new version. It captures the repeatable checks for skill metadata, installer validation, package shape, and smoke-test prompts across supported platforms.

## Notes For Publishing

- Keep the skill folder itself clean and Codex-facing.
- Put repository-level docs and tooling at the repo root, not inside the skill folder.
- Update `video-localization-pipeline/agents/openai.yaml` if the display name, prompt, or branding changes.
- Revalidate the skill after edits if you have access to the Codex skill validation tooling.
- For Claude Code support, keep treating this package as a skill install, not a plugin manifest.
- For opencode support, keep the installer aligned with `opencode.json` `skills.paths` behavior.
