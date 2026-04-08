# video-localization-pipeline-skill

Open-source Codex skill for running, inspecting, and debugging a multilingual video localization pipeline.

This repository packages the `video-localization-pipeline` skill as a standalone distribution repo so it can be versioned, shared, and installed independently of a specific local Codex setup.

## What This Skill Helps With

- Run a repo's existing dubbing pipeline with `scripts.process_single` or `scripts.process_batch`
- Enable source-voice cloning with `--voice-clone`
- Tighten subtitle-to-speech timing with `--line-sync`
- Inspect `workspace/` artifacts such as `zh.srt`, `en.srt`, `voiceover.wav`, and `manifest.json`
- Debug short timing windows with `scripts.debug_alignment`

The skill is designed for repos that already expose a similar workflow and file layout. The reference implementation happens to be Chinese-to-English, but the skill naming and triggering are intentionally broader: source and target languages can vary as long as the repo exposes comparable dubbing and localization scripts.

## Install

Clone this repository anywhere, then install the skill into Codex:

```bash
./scripts/install.sh
```

By default, this creates a symlink at:

```bash
${CODEX_HOME:-$HOME/.codex}/skills/video-localization-pipeline
```

If you prefer a physical copy instead of a symlink:

```bash
./scripts/install.sh --copy
```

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

## Usage

Once installed, invoke it like:

```text
Use $video-localization-pipeline to generate localized versions of a video, inspect manifest outputs, or debug line-sync timing in a video localization repo.
```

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

## Notes For Publishing

- Keep the skill folder itself clean and Codex-facing.
- Put repository-level docs and tooling at the repo root, not inside the skill folder.
- Update `video-localization-pipeline/agents/openai.yaml` if the display name, prompt, or branding changes.
- Revalidate the skill after edits if you have access to the Codex skill validation tooling.
