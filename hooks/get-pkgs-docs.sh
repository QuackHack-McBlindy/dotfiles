#!/usr/bin/env bash
# dotfiles/hooks/get-pkgs-docs.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «

# creates package documentation out of it's README.md

set -euo pipefail

PACKAGES_DIR="packages"
DOCS_DIR="docs/src/content/docs/packages"

mkdir -p "$DOCS_DIR"

find "$PACKAGES_DIR" -mindepth 1 -maxdepth 1 -type d -print0 |
while IFS= read -r -d '' dir; do
    pkg_name="$(basename "$dir")"
    readme="$dir/README.md"
    out="$DOCS_DIR/${pkg_name}.md"

    if [[ ! -f "$readme" ]]; then
        echo "skipping $pkg_name (no README.md)" >&2
        continue
    fi

    has_title=false
    if head -n1 "$readme" | grep -qx -- '---' \
       && awk 'NR==1{next} /^---[[:space:]]*$/{exit} {print}' "$readme" \
          | grep -qE '^[[:space:]]*title[[:space:]]*:[[:space:]]*[^[:space:]]'; then
        has_title=true
    fi

    if $has_title; then
        cp "$readme" "$out"
    else
        body="$(awk '
            BEGIN { in_fm = 0 }
            NR == 1 && /^---[[:space:]]*$/ { in_fm = 1; next }
            in_fm && /^---[[:space:]]*$/ { in_fm = 0; next }
            in_fm { next }
            { print }
        ' "$readme")"
        {
            printf -- '---\n'
            printf 'title: %s\n' "$pkg_name"
            printf 'description: %s Nix package.\n' "$pkg_name"
            printf -- '---\n\n'
            printf '%s\n' "$body"
        } > "$out"
    fi

    echo "$pkg_name -> $out"
done
