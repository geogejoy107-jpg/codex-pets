# Agent Collaboration Rules

This repository stores shareable Codex desktop pet packages.

## Ownership

- Keep one pet per directory under `pets/<pet-id>`.
- Do not rename an existing pet id unless the maintainer asks for it.
- Do not overwrite another agent's generated source assets without preserving the old version in git history.
- Keep installed local packages under `~/.codex/pets` separate from this repository's source tree.

## Required Files

Each pet package must include:

- `pet.json`
- `spritesheet.webp`

Each pet should also have a preview under `previews/<pet-id>/contact-sheet.png`.

## Validation

Before proposing a change:

- Confirm the atlas is `1536x1872`.
- Confirm the atlas has no validation errors or warnings.
- Confirm the package installs under `~/.codex/pets/<pet-id>`.
- Visually inspect the contact sheet.

## Git Workflow

- Use branches or pull requests for multi-agent changes.
- Keep commits focused on one pet or one repo-level policy change.
- Do not commit private account tokens, local auth files, generated logs, or unrelated workspace files.
- If a pet is inspired by an existing character, keep README language clear that it is fan-made and avoid official logos or copied source art.
