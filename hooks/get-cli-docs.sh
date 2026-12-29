#!/usr/bin/env bash
# dotfiles/hooks/get-cli-docs.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «

# generate markdown docs for all yo scripts (CLI reference).
# dumps markdown files at docs/src/content/docs/cli/

set -euo pipefail

FLAKE_REF="${FLAKE_REF:-.}"
CONFIG_PATH="${CONFIG_PATH:-nixosConfigurations.$(hostname).config}"
OUT_DIR="${OUT_DIR:-docs/src/content/docs/cli}"
FALLBACK_CATEGORY="${FALLBACK_CATEGORY:-Uncategorized}"

command -v nix >/dev/null || { echo "nix not found" >&2; exit 1; }
command -v jq  >/dev/null || { echo "jq not found"  >&2; exit 1; }

mkdir -p "$OUT_DIR"
echo "Evaluating ${FLAKE_REF}#${CONFIG_PATH}.yo.scripts …"

json=$(nix eval --json "${FLAKE_REF}#${CONFIG_PATH}.yo.scripts" --apply '
  scripts:
  let
    names = builtins.attrNames scripts;
    serialize = n: let
      s = scripts.${n};
      params = s.parameters or [];
    in {
      description = s.description or null;
      category    = s.category    or null;
      enable      = s.enable      or true;
      logLevel    = s.logLevel    or null;
      autoStart   = s.autoStart   or null;
      parameters = map (p: {
        name        = p.name;
        description = p.description or "";
        optional    = p.optional or false;
        default     = p.default or null;
      }) params;
    };
  in builtins.listToAttrs (map (n: { name = n; value = serialize n; }) names)
')

rm -f "$OUT_DIR"/*.md
count=0

while IFS= read -r entry; do
  name=$(jq -r '.key' <<<"$entry")
  script=$(jq -c '.value' <<<"$entry")
  out="$OUT_DIR/$name.md"
  printf '  → %s\n' "$out"

  {
    printf -- '---\n'
    printf 'title: %s\n' "$name"
    printf 'description: %s\n' "$(jq -r '(.description // "") | @json' <<<"$script")"
    printf -- '---\n\n'

    printf '# `%s`\n\n' "$name"

    printf '## Properties\n\n| Property | Value |\n|---|---|\n'
    jq -r '
      "| description | \((.description // "—") | tostring | gsub("\n"; " ") | split("|") | join("\\|")) |",
      "| category | \((.category // "—") | tostring | split("|") | join("\\|")) |",
      "| enable | \(.enable) |",
      "| logLevel | \((.logLevel // "—") | tostring) |",
      "| autoStart | \(if .autoStart == null then "—" else (.autoStart | tostring) end) |"
    ' <<<"$script"

    param_count=$(jq '.parameters | length' <<<"$script")
    printf '\n## Parameters\n\n'
    if [ "$param_count" -eq 0 ]; then
      printf '_This script takes no parameters._\n'
    else
      printf '| Name | Required | Default | Description |\n|---|---|---|---|\n'
      jq -r '
        .parameters[]
        | "| `\(.name)` | \(if .optional then "optional" else "**required**" end)"
          + " | \(if .default == null then "—" else "`" + (.default | tostring | split("|") | join("\\|")) + "`" end)"
          + " | \((.description // "") | tostring | gsub("\n"; " ") | split("|") | join("\\|")) |"
      ' <<<"$script"
    fi
  } > "$out"

  count=$((count + 1))
done < <(jq -c 'to_entries[]' <<<"$json")


printf '  → %s\n' "$OUT_DIR/index.md"

{
  printf -- '---\n'
  printf 'title: View all CLI commands\n'
  printf 'description: All CLI scripts listed by category.\n'
  printf -- '---\n\n'

  printf '# **CLI Commands**\n\n'
  printf 'Browse scripts by category\n\n'

  jq -r --arg fallback "$FALLBACK_CATEGORY" '
    [ to_entries[]
      | { name: .key, category: (.value.category // $fallback) } ]
    | group_by(.category)
    | map({
        category: .[0].category,
        scripts: (map(.name) | sort)
      })
    | sort_by(.category)
    | map(
        "## **\(.category)**\n" +
        (.scripts | map("- [\(.)](./\(.)/)") | join("\n"))
      )
    | join("\n\n")
  ' <<<"$json"
} > "$OUT_DIR/index.md"

printf '\nWrote %d CLI doc(s) + index.md to %s\n' "$count" "$OUT_DIR"
