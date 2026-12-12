# dotfiles/home/.shell/functions.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# 🦆 says ⮞ sourced bash aliases (mostly junk)


t() {
  local -a args=()
  for arg in "$@"; do
    if [[ "$arg" == -* ]]; then
      args+=("$arg")
    else
      args+=("$(realpath -m -- "$arg")")
    fi
  done
  gnome-text-editor "${args[@]}" >/dev/null 2>&1 &
}

# 🦆 ⮞ pip
pip3() {
    PIP_REQUIRE_VIRTUALENV="" pip3 "$@"
}

# 🦆 ⮞ RAINBOW $1
rainbow_text() {
    local text="$1"
    local colors=(
        "\033[38;5;196m"  # Red
        "\033[38;5;202m"  # Orange
        "\033[38;5;226m"  # Yellow
        "\033[38;5;46m"   # Green
        "\033[38;5;51m"   # Cyan
        "\033[38;5;189m"  # Blue
        "\033[38;5;99m"   # Purple
        "\033[0m"         # Reset color
    )
    local colored_text=""
    local color_index=0
    for ((i = 0; i < ${#text}; i++)); do
        colored_text+="${colors[$((color_index % ${#colors[@]}))]}${text:$i:1}\033[0m"
        ((color_index++))
    done
    echo -e ""
    echo -e "🌈 "
    echo -e "$colored_text"
}


# 🦆 ⮞ create dir and cd into it
mkd() {
    mkdir "${1}" && cd "${1}"
}

path() {
  echo -e "${PATH//:/\\n}"
}



# 🦆 ⮞ copy pipe or fallback copy $1 to clip
c() {
  local clip_cmd
  if command -v wl-copy >/dev/null 2>&1; then
    clip_cmd=(wl-copy)
  elif command -v xclip >/dev/null 2>&1; then
    clip_cmd=(xclip -selection clipboard)
  else
    echo "c: neither wl-copy nor xclip found" >&2
    return 1
  fi

  if [ -t 0 ]; then
    if [ -z "$1" ]; then
      echo "Usage: c [file]" >&2
      echo "  or:  some_command | c" >&2
      return 1
    fi
    "${clip_cmd[@]}" < "$1"
  else
    "${clip_cmd[@]}"
  fi
}

space() {
  df -h . | awk 'NR==2 {print $3 " / " $2}'
}

# Use original ls if any other arguments are provided
#ls() {
#    if [[ "$1" =~ ^- ]]; then
#        command ls "$@"
#    else
#        command lsd --tree --depth 1 "$@"
#    fi
#}
