# dotfiles/bin/productivity/png2gif.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{
  self,
  config,
  pkgs,
  cmdHelpers,
  ...
} : {
  yo.scripts = {
    png2gif = {
      description = "Creates a .GIF from .PNG files in current directory.";
      category = "⚡ Productivity";
      parameters = [
        { name = "fps";    description = "frames per second (default 5 = 0.2s/frame)"; optional = true; default = 5;  type = "int"; }
        { name = "width";  description = "max output width in px (0 = unset)"; optional = true; default = 0; type = "int"; }
        { name = "height"; description = "max output height in px (0 = unset)"; optional = true; default = 0; type = "int"; }
      ];
      code = ''
        ${cmdHelpers}
        set -euo pipefail
        set +f                       # ensure globbing is on

        INPUT_GLOB="''${PNG2GIF_GLOB:-*.png}"
        OUTPUT="''${PNG2GIF_OUTPUT:-out.gif}"
        LOOP="''${PNG2GIF_LOOP:-0}"
        OPTIMIZE="''${PNG2GIF_OPTIMIZE:-true}"
        DEBUG="''${PNG2GIF_DEBUG:-0}"

        FPS="''${fps:-5}"
        WIDTH="''${width:-0}"
        HEIGHT="''${height:-0}"

        MAGICK="${pkgs.imagemagick}/bin/magick"
        if [[ ! -x "$MAGICK" ]]; then
          echo "Error: ImageMagick not found at $MAGICK" >&2
          exit 1
        fi

        for v in FPS WIDTH HEIGHT; do
          val="''${!v}"
          [[ "$val" =~ ^[0-9]+$ ]] || { echo "Error: $v must be a non-negative int, got '$val'" >&2; exit 1; }
        done
        (( FPS > 0 )) || { echo "Error: fps must be > 0" >&2; exit 1; }

        DELAY=$((100 / FPS))

        RESIZE=""
        if   (( WIDTH > 0 && HEIGHT > 0 )); then RESIZE="''${WIDTH}x''${HEIGHT}"
        elif (( WIDTH > 0 ));              then RESIZE="''${WIDTH}x"
        elif (( HEIGHT > 0 ));             then RESIZE="x''${HEIGHT}"
        fi

        shopt -s nullglob
        files=($INPUT_GLOB)
        [[ ''${#files[@]} -gt 0 ]] || { echo "Error: no files matching '$INPUT_GLOB' in $(pwd)" >&2; exit 1; }
        mapfile -t files < <(printf '%s\n' "''${files[@]}" | sort -V)


        out_dir="$(dirname -- "$OUTPUT")"
        if ! [[ -w "$out_dir" ]]; then
          echo "Error: output directory '$out_dir' is not writable (cwd=$(pwd))" >&2
          echo "  Hint: is this an encrypted mount that's currently locked?" >&2
          exit 1
        fi

        echo "Building '$OUTPUT' from ''${#files[@]} image(s) @ ''${FPS} fps (delay ''${DELAY}/100s)"
        echo "  cwd=$(pwd)  glob=''${INPUT_GLOB}  loop=''${LOOP}  resize=''${RESIZE:-none}  optimize=''${OPTIMIZE}"

        OUT_SPEC="gif:$OUTPUT"

        run_magick() {
          local -a args=("$@")
          if [[ "$DEBUG" == "1" ]]; then
            printf 'CMD: %q ' "$MAGICK" "''${args[@]}"; printf '\n'
          fi
          "$MAGICK" "''${args[@]}"
        }


        base=(-delay "$DELAY" -loop "$LOOP")
        base+=("''${files[@]}")

        ok=0
        if [[ "$OPTIMIZE" == "true" ]]; then
          post=()
          [[ -n "$RESIZE" ]] && post+=(-resize "$RESIZE")
          post+=(-strip -layers optimize)
          if run_magick "''${base[@]}" "''${post[@]}" "$OUT_SPEC"; then
            ok=1
          else
            echo "Warn: 'optimize' pass failed, retrying without -layers optimize…" >&2
            post=()
            [[ -n "$RESIZE" ]] && post+=(-resize "$RESIZE")
            post+=(-strip)
            run_magick "''${base[@]}" "''${post[@]}" "$OUT_SPEC" && ok=1
          fi
        else
          post=()
          [[ -n "$RESIZE" ]] && post+=(-resize "$RESIZE")
          post+=(-strip)
          run_magick "''${base[@]}" "''${post[@]}" "$OUT_SPEC" && ok=1
        fi

        if [[ "$ok" -ne 1 ]]; then
          echo "Warn: all optimized attempts failed, trying bare invocation…" >&2
          run_magick -delay "$DELAY" -loop "$LOOP" "''${files[@]}" "$OUT_SPEC" && ok=1
        fi

        [[ "$ok" -eq 1 ]] || { echo "Error: all magick attempts failed — see errors above." >&2; exit 1; }
        echo "Done: $OUTPUT"
      '';
    };

  };}
