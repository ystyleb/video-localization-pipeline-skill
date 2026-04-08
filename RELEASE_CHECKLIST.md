# Release Checklist

Use this checklist before publishing a new version of `video-localization-pipeline-skill`.

## 1. Skill Metadata

- Confirm `video-localization-pipeline/SKILL.md` still matches the actual workflow and repo assumptions
- Confirm `video-localization-pipeline/agents/openai.yaml` still matches the skill name, display text, and branding
- Revalidate the skill with your available validation tooling if that tooling is installed locally

## 2. Repository Docs

- Confirm [README.md](./README.md) still matches the supported platforms and install flow
- Confirm install examples use the current skill name: `video-localization-pipeline`
- Confirm compatibility notes, non-goals, and FAQ still reflect the repo's current scope

## 3. Installer Validation

- Run `./scripts/install.sh --help`
- Validate Codex install:
  - `./scripts/install.sh --platform codex`
- Validate Claude Code install:
  - `./scripts/install.sh --platform claude`
- Validate OpenClaw install:
  - `./scripts/install.sh --platform openclaw`
- Validate opencode install:
  - `./scripts/install.sh --platform opencode`
- If you changed installer behavior, also test `--copy`
- If you changed Claude Code docs, also test a repo-local install with `--target-root /path/to/repo/.claude/skills`

## 4. Package Shape

- Confirm the root repo only contains publishing-oriented files and the skill folder
- Confirm the skill contents remain under `video-localization-pipeline/`
- Confirm asset paths referenced by `agents/openai.yaml` still exist

## 5. Git Hygiene

- Confirm `git status` is clean except for the files intended for release
- Write a release-oriented commit message
- Add a tag if you are cutting a versioned release
- Prepare release notes that summarize platform support, installer behavior, and any workflow changes

## 6. Suggested Smoke Test Prompts

- "Use $video-localization-pipeline to inspect this repo and tell me whether it matches the expected workflow."
- "Use $video-localization-pipeline to explain how to run a localized version of this video with voice cloning."
- "Use $video-localization-pipeline to debug a short timing mismatch without rerendering the entire video."
