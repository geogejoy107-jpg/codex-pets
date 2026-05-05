#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: scripts/install-pet.sh <pet-id>" >&2
  exit 2
fi

pet_id="$1"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="$repo_root/pets/$pet_id"
target_dir="${CODEX_HOME:-$HOME/.codex}/pets/$pet_id"

if [[ ! -f "$source_dir/pet.json" || ! -f "$source_dir/spritesheet.webp" ]]; then
  echo "missing pet package files in $source_dir" >&2
  exit 1
fi

mkdir -p "$(dirname "$target_dir")"
rm -rf "$target_dir"
cp -R "$source_dir" "$target_dir"
echo "installed $pet_id to $target_dir"
