{
  config,
  lib,
  ...
} : {
    file.".config/mako/config" = ''
      font=DejaVu Sans 40
      markup=1


      background-color=#0b2e0bff
      text-color=#d4ffd4ff
      border-color=#2e7d32ff
      progress-color=#66bb6aff


      width=800
      height=600
      padding=40
      margin=30
      outer-margin=60
      border-size=8
      border-radius=32


      icons=1
      max-icon-size=128
      icon-path=/usr/share/icons/hicolor:/usr/share/pixmaps


      max-visible=3
      max-history=50
      history=1
      sort=-time
      anchor=top-right
      layer=overlay


      default-timeout=10000
      ignore-timeout=1


      actions=1


      format=<b>%s</b>\n%b


      on-notify=exec mpv --no-video --no-terminal --really-quiet /home/pungkula/dotfiles/modules/themes/sounds/quack.mp3

    '';}
