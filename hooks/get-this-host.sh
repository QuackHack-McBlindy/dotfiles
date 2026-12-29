#!/usr/bin/env bash
# dotfiles/hooks/get-this-host.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «

# Creates config.this docs for a specified host

set -euo pipefail

HOST="${1:?usage: $0 <host>}"
FLAKE="${FLAKE:-.}"
REPO_ROOT="${REPO_ROOT:-$PWD}"
README="$REPO_ROOT/hosts/$HOST/README.md"
START='<!--- THIS_START --->'
END='<!--- THIS_END --->'


JSON=""
for p in "nixosConfigurations.$HOST.config.this" \
         "nixosConfigurations.$HOST.this" \
         "$HOST.config.this" \
         "$HOST.this" \
         "$HOST"; do
    if JSON=$(nix eval --json --apply '
        let
          clean = x:
            if builtins.isAttrs x && (x.type or null) == "derivation" then x.outPath
            else if builtins.isAttrs x then builtins.mapAttrs (_: clean) x
            else if builtins.isList x then map clean x
            else if builtins.isPath x then toString x
            else x;
        in clean
    ' "$FLAKE#$p" 2>/dev/null) && [[ -n "$JSON" ]]; then
        break
    fi
    JSON=""
done
[[ -n "$JSON" ]] || { echo "error: no config.this for host '$HOST'" >&2; exit 1; }


NIX_SRC=$(printf '%s' "$JSON" | python3 -c '
import json, sys, re

IDENT = re.compile(r"^[a-zA-Z_][a-zA-Z0-9_\x27-]*$")

def key(k):
    return k if IDENT.match(k) else json.dumps(k)

def to_nix(obj, indent=0):
    sp = "  " * indent
    if isinstance(obj, dict):
        if not obj:
            return "{ }"
        out = ["{"]
        for k, v in obj.items():
            out.append(f"{sp}  {key(k)} = {to_nix(v, indent+1)};")
        out.append(sp + "}")
        return "\n".join(out)
    if isinstance(obj, list):
        if not obj:
            return "[ ]"
        out = ["["]
        for v in obj:
            out.append(f"{sp}  {to_nix(v, indent+1)}")
        out.append(sp + "]")
        return "\n".join(out)
    if isinstance(obj, bool):
        return "true" if obj else "false"
    if obj is None:
        return "null"
    if isinstance(obj, str):
        return json.dumps(obj)
    return str(obj)

sys.stdout.write(to_nix(json.load(sys.stdin)))
')


FMT=""
for name in nixfmt alejandra nixpkgs-fmt; do
    command -v "$name" >/dev/null 2>&1 && { FMT="$(command -v "$name")"; break; }
done
if [[ -z "$FMT" ]]; then
    echo "note: no formatter on PATH, pulling nixfmt-rfc-style…" >&2
    out=""
    out=$(nix build 'nixpkgs#nixfmt-rfc-style' --no-link --print-out-paths 2>/dev/null) \
        || out=$(nix build '<nixpkgs>' -A nixfmt-rfc-style --no-link --print-out-paths 2>/dev/null) \
        || true
    [[ -x "$out/bin/nixfmt" ]] && FMT="$out/bin/nixfmt"
fi
[[ -n "$FMT" ]] || { echo "error: no nix formatter available" >&2; exit 1; }

FORMATTED=$(printf '%s\n' "$NIX_SRC" | "$FMT") || {
    echo "error: $FMT failed on the generated nix" >&2
    exit 1
}


if [[ $(printf '%s' "$FORMATTED" | wc -l) -lt 2 ]]; then
    echo "error: formatter produced a single line — aborting" >&2
    printf 'first 200 chars: %.200s\n' "$FORMATTED" >&2
    exit 1
fi


BLOCK=$(printf '```nix\n%s\n```' "$FORMATTED")
mkdir -p "$REPO_ROOT/hosts/$HOST"

if [[ ! -f "$README" ]]; then
    printf '# %s\n\n%s\n%s\n%s\n' "$HOST" "$START" "$BLOCK" "$END" > "$README"
    echo "created $README"
elif ! grep -qF "$START" "$README"; then
    printf '\n%s\n%s\n%s\n' "$START" "$BLOCK" "$END" >> "$README"
    echo "appended to $README"
else
    bf=$(mktemp); printf '%s\n' "$BLOCK" > "$bf"
    awk -v s="$START" -v e="$END" -v bf="$bf" '
        $0 == s { print; while ((getline l < bf) > 0) print l; close(bf); skip=1; next }
        skip && $0 == e { skip=0 }
        !skip { print }
    ' "$README" > "$README.tmp" && mv "$README.tmp" "$README"
    rm -f "$bf"
    echo "updated $README"
fi
