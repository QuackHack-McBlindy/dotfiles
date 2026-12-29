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

    if [[ -f "$readme" ]]; then
        cp "$readme" "$DOCS_DIR/${pkg_name}.md"
        echo "$pkg_name -> $DOCS_DIR/${pkg_name}.md"
    else
        echo "skipping $pkg_name (no README.md)" >&2
    fi
done
