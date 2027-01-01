# dotfiles/home/.shell/functions.sh ⮞ https://github.com/quackhack-mcblindy/dotfiles
# 🦆 says ⮞ sourced bash functions (mostly junk)


# 🦆 ⮞ CD HISTORY
declare -ga __dir_history=("$PWD")
declare -gi __dir_history_index=0

# 🦆 ⮞ interactive cd with history
function cd() {
    local target

    if [[ $# -eq 0 ]]; then
        target=$(find ~ -type d 2>/dev/null | fzf) || return
        [[ -n "$target" ]] || return 0
    else
        target=$1
    fi

    builtin cd -- "$target" || return

    [[ "$PWD" == "${__dir_history[__dir_history_index]}" ]] && return 0

    __dir_history=(
        "${__dir_history[@]:0:$((__dir_history_index + 1))}"
    )

    __dir_history+=( "$PWD" )
    __dir_history_index=$((${#__dir_history[@]} - 1))

    lsd --tree --depth 1 --hyperlink=auto
}

# BACK
function __dir_back() {
    (( __dir_history_index > 0 )) || return 0

    local target=$((__dir_history_index - 1))

    builtin cd -- "${__dir_history[$target]}" || return
    __dir_history_index=$target
}

# FORWARD
function __dir_forward() {
    (( __dir_history_index < ${#__dir_history[@]} - 1 )) || return 0

    local target=$((__dir_history_index + 1))

    builtin cd -- "${__dir_history[$target]}" || return
    __dir_history_index=$target
}




hidden() {
    firejail --net=tornet bash -c "$*";
}

lsc() {
    git clone https://github.com/quackhack-mcblindy/dotfiles.git /tmp/dotfiles &&
    cd /tmp/dotfiles && rm -rf .git &&
    {
        nix-shell -p eza --run 'eza --code'
    }
    rm -rf /tmp/dotfiles
}


#ls() {
#    local -A dims
#    local max=0 f name w h
#    local files=( ./*.png )

#    if [[ -e "${files[0]}" ]]; then
#        while read -r name w h; do
#            [[ -z "$name" ]] && continue
#            dims["$name"]="${w}x${h}"
#            (( ${#name} > max )) && max=${#name}
#        done < <(identify -format '%f %w %h\n' "${files[@]}" 2>/dev/null)
#    fi

#    lsd --tree --depth 1 --icon always --color always |
#    while IFS= read -r line; do
#        local clean
#        clean=$(printf '%s' "$line" | sed -E 's/\x1B\[[0-9;]*[a-zA-Z]//g')

#        local target="${clean##* }"
#        target="${target##*─ }"

#        if [[ -n "${dims[$target]+_}" ]]; then
#            local pad=$(( max - ${#target} + 2 ))
#            printf '%s%*s\033[90m[%s]\033[0m\n' "$line" "$pad" '' "${dims[$target]}"
#        else
#            printf '%s\n' "$line"
#        fi
#    done
#}

# copy file content of a directory to clipboard
c0() {
    if [ "$#" -eq 0 ]; then
        echo "Usage: c0 file1 [file2 ...]" >&2
        return 1
    fi
    local f
    for f in "$@"; do
        printf '===== %s =====\n' "$f"
        cat "$f"
        printf '\n\n'
    done | wl-copy
}

cdir() {
    local target=37000
    local total=0
    local n_included=0
    local output=""
    local -a excluded=()
    local f raw block_len

    while IFS= read -r -d '' f; do
        if ! file --mime-type -b "$f" | grep -q '^text/'; then
            continue
        fi

        raw=$( { printf '===== %s =====\n' "$f"; cat "$f"; printf '\n\n'; printf '_'; } )
        block_len=$(( ${#raw} - 1 ))

        if (( total + block_len > target )); then
            excluded+=("$f")
        else
            output+="${raw%_}"
            total=$(( total + block_len ))
            n_included=$(( n_included + 1 ))
        fi
    done < <(
        find . -type f \
          -not -path '*/.git/*' \
          -not -path '*/.github/*' \
          -not -path '*/hooks/*' \
          -not -path '*/images/*' \
          -not -path '*/sprites/*' \
          -not -path '*/icons/*' \
          -not -path '*/dump/*' \
          -not -path '*/release/*' \
          -not -path '*/target/*' \
          -not -path '*/.cache/*' \
          -not -path '*/Screenshots/*' \
          -not -name '.gitignore' \
          -not -name '.pre-commit-config.yaml' \
          -not -name 'CHANGELOG.md' \
          -not -name 'flake.lock' \
          -not -name 'LICENSE' \
          -print0 \
        | sort -z
    )

    if (( n_included > 0 )); then
        printf '%s' "$output" | wl-copy
        printf 'Included: %d files, %d chars\n' "$n_included" "$total"
    else
        printf 'No files fit under %d chars (each one alone is too big)\n' "$target"
    fi

    if (( ${#excluded[@]} > 0 )); then
        printf '\nNot included (%d files) — run to copy:\n' "${#excluded[@]}"
        printf 'c0'
        for f in "${excluded[@]}"; do
            printf ' %q' "$f"
        done
        printf '\n'
    fi
}

####### IMAGEMAGICK ##########


scale() {
    [[ $# -eq 2 ]] || return 1

    input="$1"
    scale="$2"

    [[ -f "$input" ]] || {
        echo "Error: file not found: $input" >&2
        return 1
    }

    if [[ ! "$scale" =~ ^([+-])([0-9]+)%$ ]]; then
        echo "Error: scale must look like +33% or -50%" >&2
        return 1
    fi

    sign="${BASH_REMATCH[1]}"
    percent="${BASH_REMATCH[2]}"

    case "$sign" in
        -)
            resize_percent=$((100 - percent))
            (( resize_percent > 0 )) || return 1
            ;;
        +)
            resize_percent=$((100 + percent))
            ;;
    esac

    extension="${input##*.}"
    basename="${input%.*}"
    output="${basename}_${resize_percent}pct.${extension}"

    magick "$input" -resize "${resize_percent}%" "$output"

    echo "$output"
}


######################

# 🦆 ⮞ view & handle user services
service() {
    systemctl --user list-units 'yo-*.service' --type=service --no-legend --no-pager \
    | awk '{print $1}' \
    | fzf --preview 'journalctl --user -u {} -r -o cat --no-pager' \
          --preview-window=right:70% \
          --bind 'enter:become(
              service="{}";
              action=$(gum choose "Restart" "Stop" "View log" "Exit") || exit;
              case $action in
                  Restart) systemctl --user restart "$service" ;;
                  Stop)    systemctl --user stop "$service" ;;
                  "View log") journalctl --user -u "$service" -n 300 --no-pager | less ;;
                  "🚫 Exit") exit ;;
              esac
          )'
}

# 🦆 ⮞ sleep $1
wait() {
    if [[ "$1" =~ ^[0-9]+$ ]]; then
        gum spin --spinner meter --title "Please wait..." -- sleep "$1"
    else
        gum spin --spinner meter --title "Please wait..." -- bash -c "$@"
    fi
}


detect_language() {
    local text="$1"
    langid <<< "$text" | awk '{print $1}'
}


send_notify() {

    notify-send -u critical "$1" "$2" && bash say "$2"
}

rm() {
  wait 1
  if gum confirm "Are you sure you want to delete this file/directory?" ; then
    if command rm "$@"; then
      echo "File/Directory deleted successfully."
    else
      wait 1
      if [ -d "$1" ]; then
        if gum confirm "This is a directory. Do you want to force remove it?" ; then
          command rm -rf "$@"
          if [ ! -d "$1" ]; then  # Check if the directory was deleted successfully
            echo "Directory deleted successfully."
          else
            echo "Failed to delete directory."
          fi
        else
          echo "Directory not deleted."
        fi
      else
        if gum confirm "Regular removal failed. Do you want to force remove this file?" ; then
          command rm -f "$@"
          if [ ! -e "$1" ]; then  # Check if the file was deleted successfully
            echo "File deleted successfully."
          else
            echo "Failed to delete file."
          fi
        else
          echo "File not deleted."
        fi
      fi
    fi
  else
    echo "File/Directory not deleted."
  fi
}


cp() {
  if command cp "$@" ; then
    echo "File copied successfully."
  else
    wait 2
    if gum confirm "Destination exists. Do you want to overwrite?" ; then
      command cp -f "$@"
    else
      echo "File not copied."
    fi
  fi
}

mv() {
  if command mv "$@" ; then
    echo "File moved successfully."
  else
    wait 2
    if gum confirm "Destination exists. Do you want to overwrite?" ; then
      command mv -f "$@"
    else
      echo "File not moved."
    fi
  fi
}


servicess() {
    local service=$(systemctl list-units --type=service | fzf --preview="systemctl status {1} | tail -20" | awk '{print $1}' | sed 's/^[* ]*//')
    if [[ -n "$service" ]]; then
        local logfile=$(mktemp)
        journalctl -u "$service" -n 100 --no-pager > "$logfile"
        gum pager < "$logfile"
        rm "$logfile"
        if gum confirm "Are you sure you want to restart the service: $service?"; then
            echo "Restarting service: $service"
            sudo systemctl restart "$service"
            wait 15
        else
            echo "Service restart canceled."
        fi
    else
        echo "No service selected"
    fi
}



extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2)   tar xvjf "$1"   ;;
      *.tar.gz)    tar xvzf "$1"   ;;
      *.bz2)       bunzip2 "$1"    ;;
      *.rar)       unrar x "$1"    ;;
      *.gz)        gunzip "$1"     ;;
      *.tar)       tar xvf "$1"    ;;
      *.tbz2)      tar xvjf "$1"   ;;
      *.tgz)       tar xvzf "$1"   ;;
      *.zip)       unzip "$1"      ;;
      *.Z)         uncompress "$1" ;;
      *.7z)        7z x "$1"       ;;
      *)           echo "Don't know how to extract '$1'..." ;;
    esac
  else
    echo "'$1' is not a valid file."
  fi
}


compress() {
  if [ -d "$1" ] || [ -f "$1" ]; then
    target="$1"
    if [ "$target" == "." ]; then
      target=$(pwd)
    fi
    case "$2" in
      tar.bz2)  tar cvjf "$target.tar.bz2" "$target"  ;;
      tar.gz)   tar cvzf "$target.tar.gz" "$target"   ;;
      bz2)      bzip2 -z "$target"                     ;;
      rar)      rar a "$target.rar" "$target"          ;;
      gz)       gzip "$target"                         ;;
      tar)      tar cvf "$target.tar" "$target"        ;;
      tbz2)     tar cvjf "$target.tbz2" "$target"      ;;
      tgz)      tar cvzf "$target.tgz" "$target"       ;;
      zip)      zip -r "$target.zip" "$target"         ;;
      Z)        compress -z "$target"                  ;;
      7z)       7z a "$target.7z" "$target"            ;;
      *)        echo "Unsupported compression format '$2'." ;;
    esac
  else
    echo "'$1' is not a valid directory or file."
  fi
}


jump() {
  thunar $PWD
}


color() {
    case $1 in
        red)    color_code=31 ;;
        green)  color_code=32 ;;
        yellow) color_code=33 ;;
        blue)   color_code=34 ;;
        magenta) color_code=35 ;;
        cyan)   color_code=36 ;;
        reset)  color_code=0 ;;
        *)      color_code=0 ;;  # default to no color if invalid input
    esac
    echo -e "\e[${color_code}m$2\e[0m"
}

blink() {
    local text="$1"
    echo -e "\033[1;32m\033[5m$text \033[0m"
}

warning() {
    notify-send "warning"
    local warn="⚠️ WARNING ! ⚠️"
    local text="$1"
    echo -e "\033[1;35m\033[5m$warn\033[0m"
    echo -e "\033[1;35m\033[5m$text\033[0m"
}

confirm() {
    if gum confirm "Do you want to proceed?"; then
        wait "$@"
        color yellow "Action completed!"
    else
        color red "Action canceled!"
    fi
}


flash() {
  if ! command -v gum &> /dev/null; then
    echo "Gum is not installed. Please install it first: https://github.com/charmbracelet/gum"
    return 1
  fi
  echo "Available Disks:"
  lsblk -d -o NAME,SIZE,TYPE | grep disk
  disk_list=$(lsblk -d -o NAME -n | xargs -n1)
  disk_list=$(echo -e "$disk_list\nExit")
  selected_disk=$(echo "$disk_list" | gum choose --header="Choose a disk:")
  if [ "$selected_disk" == "Exit" ]; then
    echo "No disk selected. Exiting."
    return 0
  fi
  echo "You selected disk: /dev/$selected_disk"
  iso_list=$(find ./result/iso/ -maxdepth 1 -type f -name '*.iso' -exec basename {} \; | sort)
  if [ -z "$iso_list" ]; then
    echo "No ISO files found in the specified directory."
    return 1
  fi
  iso_list=$(echo -e "$iso_list\nExit")
  selected_iso=$(echo "$iso_list" | gum choose --header="Choose an ISO file:")
  if [ "$selected_iso" == "Exit" ]; then
    echo "No ISO selected. Exiting."
    return 0
  fi
  echo "You selected ISO: $selected_iso"
  if gum confirm "Warning: This will erase the entire disk /dev/$selected_disk. Are you sure you want to proceed?"; then
    echo "Proceeding with wiping the disk..."
    sudo dd if=/dev/zero of=/dev/$selected_disk bs=1M status=progress
    echo "Disk /dev/$selected_disk has been wiped."
    if gum confirm "REMOVE USB STICK AND INSERT AGAIN"; then
      echo "Action confirmed! Flashing the ISO..."
      sudo dd if="./result/iso/$selected_iso" of="/dev/$selected_disk" bs=4M status=progress && echo "Flashed successfully!"
    else
      echo "Action canceled. No flashing performed."
    fi
  else
    echo "Disk wipe canceled. No action taken."
  fi
}


req_sudo() {
  if [ "$EUID" -ne 0 ]; then
    echo -e "\033[1;31m[ERROR]\033[0m YO SUDO PLZ!"
    return 1
  fi
}


ports() {
  sudo lsof -iTCP -sTCP:LISTEN -nP | fzf \
    --header='Select a listening port to inspect/kill' \
    --preview='echo {} | awk '"'"'{print $2}'"'"' | xargs -I {} ps -fp {}' \
    --bind 'enter:execute-silent(echo {} | awk '"'"'{print $2}'"'"' | xargs -I {} kill -9 {})+abort'
}


decrypt() {
  local filepath="$1"
  age-plugin-yubikey --identity --slot 1 > /home/pungkula/dotfiles/home/.config/Yubico/yubikey-identity.txt
  rage -d "$filepath" -i /home/pungkula/dotfiles/home/.config/Yubico/yubikey-identity.txt
}

encrypt() {
  local filepath="$1"
  local decrypted_filepath="$filepath_DECRYPTED"
  mv "$filepath" "$decrypted_filepath"
  if rage -r age1yubikey1q0ek47e26sg9eej2xlvxj308fgw8h8ajgx6ucagjzlm9tzgxtckdw35eg0m -o "$filepath" "$decrypted_filepath"; then
    rm -f "$decrypted_filepath"
    echo -e "\033[1;32m\033[5mSuccessfully encrypted \033[1;31m$filepath\033[0m \033[5m\033[1;32m!"
  else
    echo -e "\033[1;31mError: Encryption failed for \033[1;37m$filepath\033[0m"
  fi
}




log() {
 journalctl -u $1 -n 200 -f -b --no-pager
}
