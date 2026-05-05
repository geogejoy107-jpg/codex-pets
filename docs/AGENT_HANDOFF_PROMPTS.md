# Agent Handoff Prompts

Use these prompts when inviting another agent or account to contribute pets.

## Recommended Access Model

Preferred:

- Add the other GitHub account as a collaborator or have it fork the repository.
- Ask the agent to work on a branch and open a pull request.
- Keep `main` as the stable package channel.

Avoid:

- Sharing a broad personal access token.
- Sharing a token that can access all repositories.
- Giving long-lived write access to an unknown agent runtime.

If token access is unavoidable, use a fine-grained token:

- Resource owner: the repo owner account or organization.
- Repository access: only this repository.
- Repository permissions: `Contents: Read and write`.
- Optional permissions only if needed for the task: `Pull requests: Read and write`, `Issues: Read and write`.
- Expiration: short, task-scoped.
- Revoke the token after the task.

## Prompt: Add A New Pet

```text
You are contributing to the shared Codex pet repository.

Repository: <repo-url>
Branch name: pet/<pet-id>

Goal:
Add a new Codex desktop pet package under pets/<pet-id>.

Required output:
- pets/<pet-id>/pet.json
- pets/<pet-id>/spritesheet.webp
- previews/<pet-id>/contact-sheet.png
- README.md updated with the new pet row

Rules:
- Do not modify unrelated pets.
- Do not commit auth files, tokens, private logs, local app state, or unrelated generated images.
- The package must install under ~/.codex/pets/<pet-id>.
- The spritesheet must validate as a 1536x1872 RGBA atlas.
- Visually inspect the contact sheet before opening a PR.
- Open a pull request into main and include screenshots/previews.

Before finishing, report:
- Files changed
- Validation result
- Preview path
- Any known animation or identity issues
```

## Prompt: Improve An Existing Pet

```text
You are editing one existing Codex pet in the shared pet repository.

Repository: <repo-url>
Branch name: fix/<pet-id>-<short-issue>
Pet id: <pet-id>
Issue to fix: <describe the animation/art/metadata problem>

Allowed files:
- pets/<pet-id>/pet.json only if metadata must change
- pets/<pet-id>/spritesheet.webp
- previews/<pet-id>/contact-sheet.png
- previews/<pet-id>/validation.json
- optional docs for this pet

Rules:
- Do not edit other pets.
- Preserve the pet id unless explicitly asked.
- Preserve the character identity and style unless the issue requires a redesign.
- Do not commit temporary generation folders or auth material.
- Run validation and inspect the contact sheet.
- Open a pull request into main.

Before finishing, report:
- What changed
- Which rows/animations were updated
- Validation result
- Preview image path or PR screenshot
```

## Prompt: Review A Pet Pull Request

```text
You are reviewing a Codex pet repository pull request.

Focus on:
- Broken package structure
- Invalid pet.json
- Missing spritesheet.webp
- Wrong atlas size or transparency
- Animation problems visible in the contact sheet
- Unrelated file changes
- Tokens, secrets, auth files, or local-machine paths
- Licensing or attribution concerns

Do not rewrite the pet unless asked.
Return findings first, ordered by severity, with file paths and line numbers when applicable.
```

## Prompt: Release Or Publish

```text
You are preparing a stable release of the shared Codex pet repository.

Goal:
Package the current main branch for sharing.

Tasks:
- Verify every pet has pet.json and spritesheet.webp.
- Verify every pet has a contact sheet preview.
- Run validation for changed pets.
- Create or update release notes.
- Do not publish to external galleries until the maintainer approves the exact version.

Report:
- Commit SHA
- Pets included
- Validation summary
- Release artifact paths
```

## Maintainer Notes

For this machine, the active GitHub account is usually `geogejoy107-jpg`. Other user accounts and web agents should contribute through branches, forks, or pull requests unless the maintainer explicitly grants direct write access.
