# dotfiles/bin/system/switch.nix
# » ★ QuackHack-McBlindY.com ★ «
{
  self,
  config,
  pkgs,
  cmdHelpers,
  ...
} : let

in {
  yo = {
    scripts = {
      switch = {
        description = "Rebuild and switch with dry runs as default ('!' to save new system generation)";
        category = "🖥️ System Management";
        aliases = [ "rb" ];
        parameters = [
          {
            name = "flake";
            description = "Path to the directory containing your flake.nix";
            optional = false;
            default = config.this.user.me.dotfilesDir;
          }
          {
            name = "!";
            description = "Save a new system generation";
            optional = true;
          }
        ];

        code = ''
          ${cmdHelpers}

          if $DRY_RUN; then
            echo "❗ Test run: reboot will revert activation"
          fi


          fetch_nix_error_log() {
            local error_location drv_path build_text

            build_text=$(
              ${pkgs.python3}/bin/python3 -c '
          import sys, json
          for line in sys.stdin:
              s = line.strip()
              if not s:
                  continue
              if s.startswith("@nix "):
                  s = s[5:]
              try:
                  obj = json.loads(s)
              except (json.JSONDecodeError, ValueError):
                  print(line, end="")
                  continue
              if isinstance(obj, dict):
                  if "msg" in obj:
                      print(obj["msg"], end="")
                  elif "text" in obj:
                      print(obj["text"], end="")
              else:
                  print(line, end="")
          ' <<< "$BUILD_OUTPUT"
            )


            error_location=$(
              grep -oE 'at «path:[^»]+»/[^:]+:[0-9]+:[0-9]+' <<< "$build_text" \
                | head -n1 | sed -E 's/^at «path:[^»]+»//'
            )

            if [[ -z "$error_location" ]]; then
              error_location=$(
                grep -oE '\-\->[[:space:]]+[^[:space:]]+:[0-9]+:[0-9]+' <<< "$build_text" \
                  | head -n1 | sed -E 's/^-->[[:space:]]+//'
              )
            fi

            if [[ -z "$error_location" ]]; then
              error_location=$(
                grep -oE "[^[:space:]\"']+\.lua:[0-9]+(:[0-9]+)?" <<< "$build_text" \
                  | head -n1
              )
            fi

            if [[ -z "$error_location" ]]; then
              error_location=$(
                grep -oE 'File "[^"]+", line [0-9]+' <<< "$build_text" \
                  | head -n1 | sed -E 's/File "([^"]+)", line ([0-9]+)/\1:\2/'
              )
            fi

            if [[ -z "$error_location" ]]; then
              error_location=$(
                grep -oE "[^[:space:]\"']+\.[A-Za-z0-9]+: line [0-9]+" <<< "$build_text" \
                  | head -n1 | sed -E 's/: line /:/'
              )
            fi

            if [[ -z "$error_location" ]]; then
              error_location=$(
                grep -oE "/[^[:space:]\"']+\.[A-Za-z0-9]+:[0-9]+(:[0-9]+)?" <<< "$build_text" \
                  | head -n1
              )
            fi


            if [[ -z "$error_location" ]]; then
              local exts='nix|lua|py|rs|sh|bash|zsh|fish|json|yaml|yml|toml|md|c|cc|cpp|h|hpp|go|js|ts|jsx|tsx|html|css|scss|sass|xml|ini|cfg|conf|vim|el|rb|pl|php|java|kt|swift|sql|diff|patch|service|desktop'
              error_location=$(
                grep -oE "[^[:space:]\"']+\.($exts):[0-9]+(:[0-9]+)?" <<< "$build_text" \
                  | head -n1
              )
            fi

            if [[ -z "$error_location" ]]; then
              error_location=$(
                grep -oE "/[^[:space:]\"']+:[0-9]+" <<< "$build_text" | head -n1
              )
            fi


            drv_path=$(
              grep -oE "Cannot build '/nix/store/[^']+\.drv'" <<< "$build_text" \
                | head -n1 | sed -E "s/^Cannot build '//; s/'$//"
            )

            if [[ -z "$drv_path" ]]; then
              drv_path=$(
                grep -oE "builder for '/nix/store/[^']+\.drv'" <<< "$build_text" \
                  | head -n1 | sed -E "s/^builder for '//; s/'$//"
              )
            fi

            if [[ -z "$drv_path" ]]; then
              drv_path=$(
                grep -oE '/nix/store/[a-z0-9]{32}-[A-Za-z0-9._+-]+\.drv' <<< "$build_text" \
                  | head -n1
              )
            fi

            if [[ -n "$error_location" ]]; then
              echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
              say_duck "🦆 ERROR LOCATION ❌🦆❌"
              echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
              echo "$error_location"
              echo
            else
              echo "🦆 Could not locate error source."
            fi

            if [[ -n "$drv_path" ]]; then
              echo "🦆 Failed derivation: $drv_path"
              echo
              nix log "$drv_path" 2>&1 | tail -n 100
            else
              echo "🦆 Could not locate failed derivation."
            fi
          }


          FAIL_COUNT_FILE="/tmp/nixos_rebuild_fail_count"

          if [[ -f "$FAIL_COUNT_FILE" ]]; then
            FAIL_COUNT=$(cat "$FAIL_COUNT_FILE")
          else
            FAIL_COUNT=0
          fi


          if $DRY_RUN; then
            rebuild_command="switch"
          else
            rebuild_command="test"
          fi

          cmd=(
            sudo ${pkgs.nixos-rebuild}/bin/nixos-rebuild
            "$rebuild_command"
            --flake "$flake"
            --show-trace
            --log-format internal-json
            -v
          )

          BUILD_LOG=$(mktemp /tmp/nixos-rebuild.XXXXXX.log)

          echo
          echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
          say_duck "🦆 STARTING REBUILD......"
          echo "⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️"
          say_duck "🔑🔑  TOUCH YUBIKEY  🔑🔑"
          echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
          echo


          set -o pipefail

          if "''${cmd[@]}" 2>&1 \
            | tee "$BUILD_LOG" \
            | ${pkgs.nix-output-monitor}/bin/nom --json
          then
            BUILD_STATUS=0
          else
            BUILD_STATUS=$?
          fi


          BUILD_OUTPUT=$(cat "$BUILD_LOG")
          rm -f "$BUILD_LOG"

          if [[ $BUILD_STATUS -eq 0 ]]; then

            if [[ $FAIL_COUNT -ge 11 ]]; then
              echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
              echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"
              echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
              echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"

              dt_info "🦆🎉 ! Rebuild successful! $FAIL_COUNT noob fails!"
              play_relax

            elif [[ $FAIL_COUNT -ge 6 ]]; then
              echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
              echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"
              echo "🦆⭐🦆⭐🦆⭐🦆🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
              echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"

              play_relax

            elif [[ $FAIL_COUNT -ge 4 ]]; then
              echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
              echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"
              echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
              echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"

              dt_info "😅 phew! $FAIL_COUNT noob fails!"
              play_win

            else
              if $DRY_RUN; then
                echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
                echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"
                echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
                echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"

              else
                echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
                echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"
                echo "🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆"
                echo "⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐🦆⭐"

                echo "⚠️⚠️⚠️⚠️⚠️⚠️ NO SYSTEM GENERATION SAVED ⚠️⚠️⚠️⚠️⚠️⚠️"
              fi

              play_win
            fi

            echo 0 > "$FAIL_COUNT_FILE"

          else
            FAIL_COUNT=$((FAIL_COUNT + 1))
            echo "$FAIL_COUNT" > "$FAIL_COUNT_FILE"

            fetch_nix_error_log

            if [[ $FAIL_COUNT -ge 5 ]]; then
              echo "❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌"
              echo "🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆"

              say_duck " FUCK!  🦆❌🦆❌🦆❌🦆❌"

              echo "❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌"
              echo "🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆"

              play_fail2

            else
              echo "❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌"
              echo "🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆"

              say_duck " FUCK!  ❌🦆❌🦆❌🦆❌🦆❌🦆"

              echo "❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌"
              echo "🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆❌🦆"

              play_fail
            fi

            exit 1
          fi
        '';

        voice = {
          enabled = true;
          priority = 5;
          fuzzy.enable = false;
          sentences = [
            "bygg om systemet"
          ];
        };
      };
    };

  };}
