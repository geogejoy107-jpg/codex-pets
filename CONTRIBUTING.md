# Contributing

## Add A Pet

1. Add `pets/<pet-id>/pet.json`.
2. Add `pets/<pet-id>/spritesheet.webp`.
3. Add `previews/<pet-id>/contact-sheet.png`.
4. Update `README.md`.
5. Validate the package locally.

## Review Checklist

- The pet id is lowercase and stable.
- `pet.json` points to `spritesheet.webp`.
- The spritesheet is `1536x1872` and has transparent cells where expected.
- The contact sheet makes animation issues easy to spot.
- The pet does not include tokens, private files, or unrelated generated artifacts.

## Account Policy

The default maintainer account for this machine is `geogejoy107-jpg`. Other accounts and agents should contribute through branches, forks, or pull requests unless the maintainer explicitly grants direct write access.
