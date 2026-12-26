{
  config,
  lib,
  ...
} : {
    file.".config/glow/glow.yml" = ''
      # dotfiles/home/.config/glow/glow.yml ⮞ https://github.com/quackhack-mcblindy/dotfiles

      # 🦆 says ⮞ style name or JSON path (default "auto")
      style: "auto"
      # 🦆 says ⮞ mouse support (TUI-mode only)
      mouse: false
      # 🦆 says ⮞ use pager to display markdown
      pager: false
      # 🦆 says ⮞ word-wrap at width
      width: 80
      # 🦆 says ⮞ show all files, including hidden and ignored.
      all: false

    '';}
