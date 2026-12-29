#!/usr/bin/env bash
# hooks/get-voice-docs.sh —
# enerate markdown docs for all voice-enabled yo scripts
# dumps the markdown files at docs/src/content/docs/voice/


set -euo pipefail

FLAKE_REF="${FLAKE_REF:-.}"
CONFIG_PATH="${CONFIG_PATH:-nixosConfigurations.$(hostname).config}"
OUT_DIR="${OUT_DIR:-docs/src/content/docs/voice}"
FALLBACK_CATEGORY="${FALLBACK_CATEGORY:-Uncategorized}"

command -v nix >/dev/null || { echo "nix not found" >&2; exit 1; }
command -v jq  >/dev/null || { echo "jq not found"  >&2; exit 1; }

mkdir -p "$OUT_DIR"
echo "Evaluating ${FLAKE_REF}#${CONFIG_PATH}.yo.scripts …"

json=$(nix eval --json "${FLAKE_REF}#${CONFIG_PATH}.yo.scripts" --apply '
  scripts:
  let
    hasVoice = n:
      scripts.${n} ? voice && scripts.${n}.voice != null;
    names = builtins.filter hasVoice (builtins.attrNames scripts);
    serialize = n: let
      s = scripts.${n};
      v = s.voice;
    in {
      description = s.description or null;
      category    = s.category    or null;
      enable      = s.enable      or true;
      voice = {
        priority = v.priority or 5;
        fuzzy = {
          enable    = v.fuzzy.enable    or false;
          threshold = v.fuzzy.threshold or 0.6;
        };
        sentences = v.sentences or [];
        lists     = v.lists     or {};
      };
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


    printf '| Property | Value |\n|---|---|\n'
    jq -r '
      "| description | \((.description // "—") | tostring | split("|") | join("\\|")) |",
      "| enable | \(.enable) |",
      "| priority | \(.voice.priority) |",
      "| fuzzy.enable | \(.voice.fuzzy.enable) |",
      "| fuzzy.threshold | \(.voice.fuzzy.threshold) |"
    ' <<<"$script"

    printf '\n## Sentences\n\n| # | Pattern | Slots Used |\n|---|---|---|\n'
    jq -r '
      .voice.sentences
      | to_entries
      | map(
          .key as $i
          | (.value | tostring) as $s
          | ($s | split("|") | join("\\|")) as $esc
          | ($s | [scan("\\{([a-zA-Z_][a-zA-Z0-9_]*)\\}")] | map(.[0]) | unique) as $slots
          | "| \($i + 1) | `\($esc)` | \(if ($slots | length) == 0 then "—" else ($slots | map("`" + . + "`") | join(", ")) end) |"
        )
      | join("\n")
    ' <<<"$script"


    printf '\n\n## Slot Value Lists\n\n'
    jq -r '
      .voice.lists
      | to_entries[]
      | if (.value | has("wildcard")) then
          "### `\(.key)`\n\n| Slot | Mode |\n|---|---|\n| `\(.key)` | wildcard = `\(.value.wildcard)` |\n"
        elif (.value | has("values")) then
          "### `\(.key).values`\n\n| `in` | `out` |\n|---|---|\n" +
          (.value.values | map(
            . as $e
            | (if ($e | type) == "object"
                then ($e.in  // "" | tostring)
                else ($e | tostring) end) as $in
            | (if ($e | type) == "object"
                then ($e.out // "" | tostring)
                else ($e | tostring) end) as $out
            | "| `\($in  | split("|") | join("\\|"))` | `\($out | split("|") | join("\\|"))` |"
          ) | join("\n")) + "\n"
        else
          empty
        end
    ' <<<"$script"
  } > "$out"

  count=$((count + 1))
done < <(jq -c 'to_entries[]' <<<"$json")


printf '  → %s\n' "$OUT_DIR/index.md"

{
  printf -- '---\n'
  printf 'title: View all voice commands\n'
  printf 'description: All voice commands listed by category.\n'
  printf -- '---\n\n'

  printf '# **Voice Commands**\n\n'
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
        (.scripts | map("- [\(.)](./\(.).md/)") | join("\n"))
      )
    | join("\n\n")
  ' <<<"$json"
} > "$OUT_DIR/index.md"

printf '\nWrote %d voice doc(s) + index.md to %s\n' "$count" "$OUT_DIR"
