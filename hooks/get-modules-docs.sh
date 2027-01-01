#!/usr/bin/env bash
# dotfiles/hooks/get-modules-docs.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
#
# generates markdown documentation from NixOS modules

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


  elem_regex="lib\\.mkIf[[:space:]]*\\([[:space:]]*lib\\.elem[[:space:]]*\"([^\"]+)\"[[:space:]]+config\\.this\\.host\\.modules\\.${category}"


  default_ref_regex="config\\.this\\.host\\.modules\\.${category}[[:space:]]+or[[:space:]]+\\[\\]"
  empty_check_regex="!=[[:space:]]*\\[\\]"

  while IFS= read -r -d '' file; do
    name=""
    enabled_by="elem"


    if grep -qE "$elem_regex" "$file"; then
      name="$(grep -oE "$elem_regex" "$file" | head -n1 | sed -E 's/^.*"([^"]+)".*$/\1/')"
      enabled_by="elem"
    fi


    if [[ -z "$name" ]]; then
      if grep -qE "$default_ref_regex" "$file" \
         && grep -qE "$empty_check_regex" "$file" \
         && grep -qE 'lib\.mkIf' "$file"; then
        base="$(basename "$file")"
        if [[ "$base" == "default.nix" ]]; then
          name="$category"
        else
          name="${base%.nix}"
        fi
        enabled_by="default"
      fi
    fi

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
      echo "  ⚠ $category/$name.md  <- $rel_src  (appended; first seen in $other)"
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
      printf '**Source:** `%s`  \n' "$rel_src"
      if [[ "$enabled_by" == "default" ]]; then
        printf '**Auto-enabled:** yes (when `config.this.host.modules.%s` is non-empty)\n\n' "$category"
      else
        printf '**Auto-enabled:** no\n\n'
      fi
      printf '## Enabling\n\n'
      if [[ "$enabled_by" == "elem" ]]; then
        printf 'Add `"%s"` to `config.this.host.modules.%s`:\n\n' "$name" "$category"
        printf '```nix\n'
        printf 'this.host.modules.%s = [ "%s" ];\n' "$category" "$name"
        printf '```\n\n'
      else
        printf 'This module is enabled automatically whenever `config.this.host.modules.%s` is non-empty:\n\n' "$category"
        printf '```nix\n'
        printf 'this.host.modules.%s = [ /* any module */ ];\n' "$category"
        printf '```\n\n'
      fi
      printf '## Source\n\n'
      printf '```nix\n'
      cat "$file"
      printf '```\n'
    } > "$out_file"

    echo "  ✓ $category/$name.md  ←  $rel_src  [$enabled_by]"
    total=$((total + 1))
  done < <(find -L "$module_dir" -type f -name '*.nix' -print0)
done


home_module="$REPO_ROOT/modules/home.nix"
home_doc="$REPO_ROOT/docs/src/content/docs/home-management/index.md"

if [[ -f "$home_module" && -f "$home_doc" ]]; then
  tmp="$(mktemp)"
  awk -v modfile="$home_module" '
    BEGIN {
      while ((getline line < modfile) > 0) module_content = module_content line "\n"
      close(modfile)
    }
    /<!--- HOME_START --->/ {
      print
      print "```nix"
      printf "%s", module_content
      print "```"
      skip = 1
      next
    }
    /<!--- HOME_END --->/ {
      skip = 0
      print
      next
    }
    !skip { print }
  ' "$home_doc" > "$tmp"
  mv "$tmp" "$home_doc"
  echo "Home Module Docs OK!"
else
  echo "Home Module Docs SKIPPED!"
fi


home_auto_module="$REPO_ROOT/modules/myHouse.nix"
home_auto_doc="$REPO_ROOT/docs/src/content/docs/home-automations/index.md"

if [[ -f "$home_auto_module" && -f "$home_auto_doc" ]]; then
  tmp="$(mktemp)"
  awk -v modfile="$home_auto_module" '
    BEGIN {
      while ((getline line < modfile) > 0) module_content = module_content line "\n"
      close(modfile)
    }
    /<!--- HOME_AUTOMATIONS_START --->/ {
      print
      print "```nix"
      printf "%s", module_content
      print "```"
      skip = 1
      next
    }
    /<!--- HOME_AUTOMATIONS_END --->/ {
      skip = 0
      print
      next
    }
    !skip { print }
  ' "$home_auto_doc" > "$tmp"
  mv "$tmp" "$home_auto_doc"
  echo "Home Automation Docs OK!"
else
  echo "Home Automation Docs SKIPPED!"
fi


home_devices_module="$REPO_ROOT/modules/devices.nix"
home_devices_doc="$REPO_ROOT/docs/src/content/docs/home-automations/devices.md"

if [[ -f "$home_devices_module" && -f "$home_devices_doc" ]]; then
  tmp="$(mktemp)"
  awk -v modfile="$home_devices_module" '
    BEGIN {
      while ((getline line < modfile) > 0) module_content = module_content line "\n"
      close(modfile)
    }
    /<!--- HOME_DEVICES_START --->/ {
      print
      print "```nix"
      printf "%s", module_content
      print "```"
      skip = 1
      next
    }
    /<!--- HOME_DEVICES_END --->/ {
      skip = 0
      print
      next
    }
    !skip { print }
  ' "$home_devices_doc" > "$tmp"
  mv "$tmp" "$home_devices_doc"
  echo "Home Devices Docs OK!"
else
  echo "Home Devices Docs SKIPPED!"
fi



home_scenes_module="$REPO_ROOT/modules/scenes.nix"
home_scenes_doc="$REPO_ROOT/docs/src/content/docs/home-automations/scenes.md"

if [[ -f "$home_scenes_module" && -f "$home_scenes_doc" ]]; then
  tmp="$(mktemp)"
  awk -v modfile="$home_scenes_module" '
    BEGIN {
      while ((getline line < modfile) > 0) module_content = module_content line "\n"
      close(modfile)
    }
    /<!--- HOME_SCENES_START --->/ {
      print
      print "```nix"
      printf "%s", module_content
      print "```"
      skip = 1
      next
    }
    /<!--- HOME_SCENES_END --->/ {
      skip = 0
      print
      next
    }
    !skip { print }
  ' "$home_scenes_doc" > "$tmp"
  mv "$tmp" "$home_scenes_doc"
  echo "Home Scenes Docs OK!"
else
  echo "Home Scenes Docs SKIPPED!"
fi


qs_readme="$REPO_ROOT/home/.config/quickshell/README.md"
qs_doc="$REPO_ROOT/docs/src/content/docs/desktop/quickshell.md"

if [[ -f "$qs_readme" && -f "$qs_doc" ]]; then
  tmp="$(mktemp)"
  awk -v modfile="$qs_readme" '
    BEGIN {
      while ((getline line < modfile) > 0) module_content = module_content line "\n"
      close(modfile)
    }
    /<!--- QUICKSHELL_START --->/ {
      print
      print "```nix"
      printf "%s", module_content
      print "```"
      skip = 1
      next
    }
    /<!--- QUICKSHELL_END --->/ {
      skip = 0
      print
      next
    }
    !skip { print }
  ' "$qs_doc" > "$tmp"
  mv "$tmp" "$qs_doc"
  echo "QuickShell Docs OK!"
else
  echo "QuickShell Docs SKIPPED!"
fi


echo ""
echo "Generated $total doc file(s) (skipped $skipped category dir(s))."
