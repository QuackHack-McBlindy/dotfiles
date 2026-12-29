# dotfiles/bin/productivity/update-docs.nix
{ # 🦆 says ⮞ updates da docs!
  self,
  lib,
  config,
  pkgs,
  cmdHelpers,
  ...
} : with lib; let

  cfg = config.yo;

  # 🦆 say ⮞ quacky hacky helper 2 escape md special charizardz yo
  escapeMD = str: let
    replacements = [
      [ "\\" "\\\\" ]
      [ "*" "\\*" ]
      [ "`" "\\`" ]
      [ "_" "\\_" ]
      [ "[" "\\[" ]
      [ "]" "\\]" ]
    ];
  in
    lib.foldl (acc: r: replaceStrings [ (builtins.elemAt r 0) ] [ (builtins.elemAt r 1) ] acc) str replacements;


in {

  yo.scripts.update-docs = {
    description = "Updates documentation files, builds host definition for docs, and extracts data from README. Must be ran after update-readme to get most recent data.";
    category = "⚡ Productivity";
    logLevel = "INFO";
    parameters = [
      { name = "readmePath"; description = "Path to README.md file"; type = "path"; optional = false; default = config.this.user.me.dotfilesDir + "/README.md"; }
    ];
    code = ''
      ${cmdHelpers}

      dt_info "Starting docs update..."

      README_PATH="$readmePath"
      dt_debug "README.md Path: $README_PATH"
      cd ${config.this.user.me.dotfilesDir}

      # 🦆 say ⮞ builds voice tables
      bash hooks/get-voice-docs.sh

      # 🦆 say ⮞ builds cli tables
      bash hooks/get-cli-docs.sh

      # 🦆 say ⮞ builds modules docs pages
      bash hooks/get-modules-docs.sh

      # 🦆 say ⮞ builds packages docs pages
      bash hooks/get-pkgs-docs.sh

      # 🦆 say ⮞ fetch config.this definitions from all hosts
      bash hooks/get-this-host.sh desktop
      bash hooks/get-this-host.sh homie
      bash hooks/get-this-host.sh fatlap
      bash hooks/get-this-host.sh laptop
      bash hooks/get-this-host.sh nasty

      HOSTS=(desktop homie fatlap laptop nasty)

      for host in "''${HOSTS[@]}"; do
        host_readme="hosts/$host/README.md"
        host_doc="docs/src/content/docs/hosts/$host.md"

        if [[ ! -f "$host_readme" ]]; then
          dt_warning "$host: no README at $host_readme, skipping"
          continue
        fi

        if [[ ! -f "$host_doc" ]]; then
          dt_warning "$host: no doc file at $host_doc, skipping"
          continue
        fi

        dt_info "$host: syncing README → $host_doc"


        awk '
          { print }
          /^---$/ { fm++; if (fm == 2) exit }
        ' "$host_doc" > "$host_doc.tmp"


        {
          echo
          cat "$host_readme"
        } >> "$host_doc.tmp"

        mv "$host_doc.tmp" "$host_doc"
      done

      KEYBINDS_SRC="$README_PATH"
      KEYBINDS_DOC="docs/src/content/docs/keybindings/keybindings.md"
      KEYBINDS_START="<!-- DOCS_KEYBINDS_START -->"
      KEYBINDS_END="<!-- DOCS_KEYBINDS_END -->"

      sync_marked_section() {
        local name="$1" src="$2" dst="$3" start="$4" end="$5"

        if [[ ! -f "$src" ]]; then
          dt_warning "$name: no source at $src, skipping"; return
        fi
        if [[ ! -f "$dst" ]]; then
          dt_warning "$name: no doc file at $dst, skipping"; return
        fi
        if ! grep -qF "$start" "$src" || ! grep -qF "$end" "$src"; then
          dt_warning "$name: markers not found in $src, skipping"; return
        fi
        if ! grep -qF "$start" "$dst" || ! grep -qF "$end" "$dst"; then
          dt_warning "$name: markers not found in $dst, skipping"; return
        fi

        dt_info "$name: syncing $src → $dst"

        local tmp
        tmp=$(mktemp)

        awk -v s="$start" -v e="$end" '
          index($0, s) { flag=1; next }
          index($0, e) { flag=0 }
          flag { print }
        ' "$src" > "$tmp"


        awk -v s="$start" -v e="$end" -v f="$tmp" '
          index($0, s) {
            print
            while ((getline line < f) > 0) print line
            close(f)
            skip=1
            next
          }
          index($0, e) {
            skip=0
            print
            next
          }
          !skip { print }
        ' "$dst" > "$dst.tmp" && mv "$dst.tmp" "$dst"

        rm -f "$tmp"
      }

      sync_marked_section "keybinds" "$README_PATH" \
        "docs/src/content/docs/keybindings/keybindings.md" \
        "<!-- DOCS_KEYBINDS_START -->" "<!-- DOCS_KEYBINDS_END -->"

      sync_marked_section "cli" "$README_PATH" \
        "docs/src/content/docs/cli/yo-cli.md" \
        "<!-- DOCS_CLI_START -->" "<!-- DOCS_CLI_END -->"

      sync_marked_section "desktop" "$README_PATH" \
        "docs/src/content/docs/desktop/desktop.md" \
        "<!-- DOCS_DESKTOP_START -->" "<!-- DOCS_DESKTOP_END -->"

    '';

  };}
