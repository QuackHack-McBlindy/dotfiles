#!/usr/bin/env bash
# dotfiles/hooks/get-options.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «

# creates JSON out of options set in hooks/.project.toml

set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
HOOKS_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
PROJECT_TOML="$HOOKS_DIR/.project.toml"

FLAKE_REF="$SCRIPT_DIR"
HOST="${HOST:-}"

CLI_OPTIONS=()
USE_CLI_OPTIONS=0

die() {
  echo "error: $*" >&2
  exit 1
}

usage() {
  cat <<'EOF'
Usage: get-options.sh [OPTIONS]

Options:
  --option1 PATH    Add an option subtree (output: PATH.json)
  --option2 PATH    Add another option subtree (output: PATH.json)
  -h, --help        Show this help

Environment:
  HOST              NixOS configuration name to document

Examples:
  bash hooks/get-options.sh
  bash hooks/get-options.sh --option1 this --option2 qs
  HOST=my-host bash hooks/get-options.sh
EOF
}

for cmd in nix jq python3; do
  command -v "$cmd" >/dev/null 2>&1 ||
    die "required command not found: $cmd"
done

[[ -f "$PROJECT_TOML" ]] ||
  die ".project.toml not found: $PROJECT_TOML"

mapfile -t CONFIG_OPTIONS < <(
  python3 -c '
import sys
import tomllib

with open(sys.argv[1], "rb") as f:
    config = tomllib.load(f)

for option in config.get("options", {}).get("include", []):
    print(option)
' "$PROJECT_TOML"
)

CONFIG_EXCLUDES_JSON="$(
  python3 -c '
import sys
import json
import tomllib

with open(sys.argv[1], "rb") as f:
    config = tomllib.load(f)

print(json.dumps(
    config.get("options", {}).get("exclude_prefixes", [])
))
' "$PROJECT_TOML"
)"

CONFIG_KEEP_JSON="$(
  python3 -c '
import sys
import json
import tomllib

with open(sys.argv[1], "rb") as f:
    config = tomllib.load(f)

print(json.dumps(
    config.get("options", {}).get("keep_attrs", [])
))
' "$PROJECT_TOML"
)"

mapfile -t CONFIG_SOURCES < <(
  python3 -c '
import sys
import tomllib

with open(sys.argv[1], "rb") as f:
    config = tomllib.load(f)

for source in config.get("paths", {}).get("sources", []):
    print(source)
' "$PROJECT_TOML"
)

while [[ $# -gt 0 ]]; do
  case "$1" in
    --option1)
      [[ $# -ge 2 ]] || die "missing value for --option1"
      CLI_OPTIONS+=("$2")
      USE_CLI_OPTIONS=1
      shift 2
      ;;

    --option1=*)
      CLI_OPTIONS+=("${1#*=}")
      USE_CLI_OPTIONS=1
      shift
      ;;

    --option2)
      [[ $# -ge 2 ]] || die "missing value for --option2"
      CLI_OPTIONS+=("$2")
      USE_CLI_OPTIONS=1
      shift 2
      ;;

    --option2=*)
      CLI_OPTIONS+=("${1#*=}")
      USE_CLI_OPTIONS=1
      shift
      ;;

    -h|--help)
      usage
      exit 0
      ;;

    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if (( USE_CLI_OPTIONS )); then
  OPTIONS_TO_BUILD=("${CLI_OPTIONS[@]}")
  OUTPUT_PATHS=()
  for opt_path in "${OPTIONS_TO_BUILD[@]}"; do
    OUTPUT_PATHS+=("hooks/${opt_path}.json")
  done
else
  OPTIONS_TO_BUILD=("${CONFIG_OPTIONS[@]}")
  OUTPUT_PATHS=("${CONFIG_SOURCES[@]}")
fi

((${#OPTIONS_TO_BUILD[@]} > 0)) ||
  die "No options configured in [options].include; provide --option1/--option2"

((${#OPTIONS_TO_BUILD[@]} == ${#OUTPUT_PATHS[@]})) ||
  die "[options].include has ${#OPTIONS_TO_BUILD[@]} entries but [paths].sources has ${#OUTPUT_PATHS[@]}; they must match"

python3 - "$CONFIG_EXCLUDES_JSON" "$CONFIG_KEEP_JSON" <<'PY'
import json
import sys

for name, value in (
    ("exclude_prefixes", sys.argv[1]),
    ("keep_attrs", sys.argv[2]),
):
    try:
        parsed = json.loads(value)
    except json.JSONDecodeError as exc:
        raise SystemExit(f"Invalid {name}: {exc}")

    if not isinstance(parsed, list):
        raise SystemExit(f"{name} must be an array")
PY

build_doc() {
  local opt_path="$1"
  local out="$2"
  local nix_out
  local json_file

  [[ -n "$opt_path" ]] || die "empty option path"

  if [[ ! "$opt_path" =~ ^[A-Za-z0-9_-]+(\.[A-Za-z0-9_-]+)*$ ]]; then
    die "invalid option path: $opt_path"
  fi

  echo >&2
  echo "Building: $out" >&2
  echo "Option path: $opt_path" >&2

  nix_out="$(
    cd "$SCRIPT_DIR"

    nix build \
      --impure \
      --show-trace \
      --no-link \
      --print-out-paths \
      --expr "
        let
          flake = builtins.getFlake (toString ./.);

          nixpkgs =
            if flake ? inputs && flake.inputs ? nixpkgs then
              flake.inputs.nixpkgs
            else
              builtins.getFlake \"nixpkgs\";

          system = builtins.currentSystem;
          pkgs = nixpkgs.legacyPackages.\${system};
          lib = nixpkgs.lib;

          optPath = \"${opt_path}\";

          excludes = builtins.fromJSON ''
            ${CONFIG_EXCLUDES_JSON}
          '';

          host = \"${HOST}\";

          optionsRoot =
            if flake ? nixosConfigurations then
              let
                configurations = flake.nixosConfigurations;
                hostNames = builtins.attrNames configurations;

                selectedHost =
                  if host != \"\" then
                    if builtins.hasAttr host configurations then
                      host
                    else
                      throw \"NixOS host '\${host}' not found. Available hosts: \${builtins.concatStringsSep \", \" hostNames}\"
                  else
                    if hostNames != [] then
                      builtins.head hostNames
                    else
                      throw \"flake.nixosConfigurations is empty\";

              in
                (builtins.getAttr selectedHost configurations).options

            else if flake ? options then
              flake.options

            else
              throw ''
                No usable options found.

                The flake must expose either:
                  - nixosConfigurations
                  - options
              '';

          rootOptions =
            lib.attrByPath
              (lib.splitString \".\" optPath)
              (throw \"Option path '\${optPath}' not found in flake options\")
              optionsRoot;

          keepName = name: value:
            let
              fullName = \"\${optPath}.\${name}\";

              excluded = builtins.any
                (prefix:
                  fullName == prefix ||
                  lib.hasPrefix \"\${prefix}.\" fullName
                )
                excludes;

            in
              !excluded;

          filtered = lib.filterAttrs keepName rootOptions;

          doc = pkgs.nixosOptionsDoc {
            options = filtered;
            warningsAreErrors = false;
          };

        in
          doc.optionsJSON
      "
  )" || die "Nix evaluation failed for option path: $opt_path"

  [[ -n "$nix_out" ]] ||
    die "Nix returned an empty output path"

  if [[ -f "$nix_out" ]]; then
    json_file="$nix_out"

  elif [[ -f "$nix_out/share/doc/nixos/options.json" ]]; then
    json_file="$nix_out/share/doc/nixos/options.json"

  else
    json_file="$(
      find "$nix_out" \
        -type f \
        -name options.json \
        -print \
        -quit 2>/dev/null || true
    )"
  fi

  [[ -n "$json_file" && -f "$json_file" ]] ||
    die "could not locate options.json in: $nix_out"

  mkdir -p "$(dirname "$out")"

  jq -e 'type == "object"' "$json_file" >/dev/null ||
    die "invalid options JSON generated for: $opt_path"

  jq . "$json_file" > "$out"

  echo "Generated: $out" >&2
  echo "Options: $(jq 'length' "$out")" >&2
}

cd "$SCRIPT_DIR"

files=()
declare -A seen_outputs=()

for i in "${!OPTIONS_TO_BUILD[@]}"; do
  opt_path="${OPTIONS_TO_BUILD[$i]}"
  configured_output="${OUTPUT_PATHS[$i]}"

  [[ -n "$opt_path" ]] || die "empty option path in configuration"
  [[ -n "$configured_output" ]] || die "empty source path for option: $opt_path"

  if [[ "$configured_output" == /* ]]; then
    output_path="$configured_output"
  else
    output_path="$SCRIPT_DIR/$configured_output"
  fi

  [[ -z "${seen_outputs[$output_path]+x}" ]] ||
    die "duplicate output path configured: $configured_output"
  seen_outputs[$output_path]=1

  build_doc "$opt_path" "$output_path"
  files+=("$output_path")
done

for f in "${files[@]}"; do

  jq -r --arg f "$(basename "$f")" '
    def undoc:
      (.value.description == null)
      or (.value.description == "")
      or (.value.description == "This option has no description.");

    def noExample:
      ((.value.example.text // "") == "");

    (to_entries | length) as $total
    | ([to_entries[] | select(undoc)] | length) as $missingDesc
    | ([to_entries[] | select(noExample)] | length) as $missingEx

    | (
        if $total == 0 then 100
        else (($total - $missingDesc) / $total * 100)
        end
      ) as $descPercent

    | (
        if $total == 0 then 100
        else (($total - $missingEx) / $total * 100)
        end
      ) as $examplePercent

    | "### \($f) — \($total) options",
      "  descriptions: \($total - $missingDesc)/\($total) (\($descPercent * 100 | floor / 100)%)",
      "  examples:     \($total - $missingEx)/\($total) (\($examplePercent * 100 | floor / 100)%)",
      "",
      (
        if $missingDesc == 0 then
          "  Missing descriptions: (none)"
        else
          "  Missing descriptions:",
          (
            to_entries[]
            | select(undoc)
            | "    - \(.key)"
          )
        end
      ),
      "",
      (
        if $missingEx == 0 then
          "  Missing examples: (none)"
        else
          "  Missing examples:",
          (
            to_entries[]
            | select(noExample)
            | "    - \(.key)"
          )
        end
      )
  ' "$f"

  echo
done

echo "Option JSON generation complete." >&2
