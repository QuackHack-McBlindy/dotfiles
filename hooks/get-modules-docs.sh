#!/usr/bin/env bash
# dotfiles/hooks/get-modules-docs.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
#
# generates markdown documentation from NixOS module definitions

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

CATEGORIES=(
  system
  services
  networking
  virtualisation
  programs
  hardware
)


DOCS_BASE="$REPO_ROOT/docs/src/content/docs/modules"

total=0
skipped=0

declare -A seen_sources=()

for category in "${CATEGORIES[@]}"; do
  module_dir="$REPO_ROOT/modules/$category"
  if [[ ! -d "$module_dir" ]]; then
    echo "skip: modules/$category (directory not found)"
    skipped=$((skipped + 1))
    continue
  fi

  out_dir="$DOCS_BASE/$category"
  mkdir -p "$out_dir"

  regex="lib\\.mkIf[[:space:]]*\\([[:space:]]*lib\\.elem[[:space:]]*\"([^\"]+)\"[[:space:]]+config\\.this\\.host\\.modules\\.${category}"

  while IFS= read -r -d '' file; do
    if ! grep -qE "$regex" "$file"; then
      continue
    fi

    name="$(grep -oE "$regex" "$file" | head -n1 | sed -E 's/^.*"([^"]+)".*$/\1/')"
    [[ -z "$name" ]] && continue

    rel_src="${file#"$REPO_ROOT/"}"
    out_file="$out_dir/$name.md"


    mkdir -p "$(dirname "$out_file")"


    if [[ -n "${seen_sources[$out_file]:-}" ]]; then
      other="${seen_sources[$out_file]}"
      {
        printf '\n## Also declared in `%s`\n\n' "$rel_src"
        printf '```nix\n'
        cat "$file"
        printf '```\n'
      } >> "$out_file"
      echo "  ⚠ $category/$name.md  ←  $rel_src  (appended; first seen in $other)"
      total=$((total + 1))
      continue
    fi
    seen_sources[$out_file]="$rel_src"

    {
      printf -- '---\n'
      printf 'title: %s\n' "$name"
      printf 'description: Auto-generated docs for the %s module (%s).\n' "$name" "$category"
      printf -- '---\n\n'
      printf '# %s\n\n' "$name"
      printf '**Category:** `%s`  \n' "$category"
      printf '**Source:** `%s`\n\n' "$rel_src"
      printf '## Enabling\n\n'
      printf 'Add `"%s"` to `config.this.host.modules.%s`:\n\n' "$name" "$category"
      printf '```nix\n'
      printf 'this.host.modules.%s = [ "%s" ];\n' "$category" "$name"
      printf '```\n\n'
      printf '## Source\n\n'
      printf '```nix\n'
      cat "$file"
      printf '```\n'
    } > "$out_file"

    echo "  ✓ $category/$name.md  ←  $rel_src"
    total=$((total + 1))
  done < <(find -L "$module_dir" -type f -name '*.nix' -print0)
done

echo ""
echo "Generated $total doc file(s) (skipped $skipped category dir(s))."
