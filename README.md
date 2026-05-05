# Codex Pets

Shared Codex desktop pet packages managed across multiple agents and GitHub accounts.

## Pets

| Pet | Package | Preview | Notes |
| --- | --- | --- | --- |
| Yui | `pets/yui` | `previews/yui/contact-sheet.png` | Fan-made AI-companion style pixel pet. |
| Yellow Helper | `pets/yellow-helper` | `previews/yellow-helper/contact-sheet.png` | Fan-made yellow helper in blue overalls. |

## Install

Install or update a pet by copying its package directory into `~/.codex/pets`.

```bash
mkdir -p ~/.codex/pets
cp -R pets/yui ~/.codex/pets/yui
```

Each pet package contains:

- `pet.json`
- `spritesheet.webp`

The current Yui spritesheet is validated as a `1536x1872` RGBA atlas.

## Collaboration Model

This repository is intended to be the shared source of truth. Agents should add or update pets through pull requests or clearly named branches, not by overwriting another agent's work in place.

Recommended branch naming:

- `pet/<pet-id>`
- `fix/<pet-id>-<issue>`
- `agent/<agent-name>/<short-task>`

## Publishing

GitHub is the canonical home. Community pet galleries can link back here or import packages from `pets/<pet-id>`.
