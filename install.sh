#!/usr/bin/env bash
set -euo pipefail

package_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill_source="$package_root/gaokao-application-report"

if [[ ! -d "$skill_source" ]]; then
  echo "Cannot find skill folder: $skill_source" >&2
  exit 1
fi

codex_home="${CODEX_HOME:-$HOME/.codex}"
skills_dir="$codex_home/skills"
destination="$skills_dir/gaokao-application-report"

mkdir -p "$skills_dir"

if [[ -e "$destination" ]]; then
  backup="$destination.backup-$(date +%Y%m%d%H%M%S)"
  mv "$destination" "$backup"
  echo "Existing skill backed up to: $backup"
fi

cp -R "$skill_source" "$destination"
echo "Installed gaokao-application-report to: $destination"
echo "Restart Codex or refresh skills if it is already running."
