# dotfiles/modules/programs/kitty.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★

# ★ ─────────────────────────────────────────────────────────────────────── ★
{ # 🦆 duck say ⮞ diz iz my 🐈 even tho i 🦆
  config,
  self,
  lib,
  pkgs,
  ...
} : let
in {
  config = lib.mkIf (lib.elem "kitty" config.this.host.modules.programs) {
    programs.kitty = {
      enable   = true;

      settings = {
        include                 = "theme.conf";
        window_margin_width     = 21.75;
        font_family             = "JetBrains Mono Nerd Font";
        font_size               = 26.0;
        cursor_shape            = "beam";
        cursor_trail            = 1;

        shell                   = "bash";
        shell_integration       = "enabled";
        confirm_os_window_close = 0;

        scrollback_lines        = 20000;
        wheel_scroll_multiplier = 3.0;

        clipboard_control       = "write-clipboard write-primary read-clipboard read-primary";
        detect_urls             = "yes";
        url_style               = "curly";
        enable_audio_bell       = false;
      };


      openActions = [
        [ # 🐈 ⮞ DIR: click = cd into it
          "protocol file"
          "mime inode/directory"
          "action send_text normal,application cd $FILE_PATH\\r"
        ]

        [ # 🐈 ⮞ TEXT: click = open
          "protocol file"
          "mime text/*"
          "action launch --type=os-window -- $EDITOR -- $FILE_PATH"
        ]

        [ # 🐈 ⮞ JSON: click = open
          "protocol file"
          "mime application/json"
          "action launch --type=overlay -- \${EDITOR} -- \${FILE_PATH}"
        ]

        [ # 🐈 ⮞ IMG: click = display inside Kitty
          "protocol file"
          "mime image/*"
          "action launch --type=overlay kitten icat --hold -- \${FILE_PATH}"
        ]

        [ # 🐈 ⮞ SVG: click = open in browser
          "protocol file"
          "ext svg"
          "action launch --type=tab firefox-esr \${FILE_PATH}"
        ]

        [ # 🐈 ⮞ PDF: click = open in Zathura
          "protocol file"
          "mime application/pdf"
          "action launch --type=tab zathura \${FILE_PATH}"
        ]

        [ # 🐈 ⮞ AUDIO: click = play in background
          "protocol file"
          "mime audio/*"
          "action launch --type=background mpv \${FILE_PATH}"
        ]

        [ # 🐈 ⮞ VIDEO: click = play in background
          "protocol file"
          "mime video/*"
          "action launch --type=background mpv \${FILE_PATH}"
        ]

        [ # 🐈 ⮞ URL: click = open new tab
          "protocol https"
          "action launch --type=tab firefox-esr $URL"
        ]
      ];

      mouseMaps = {
        # 🐈 says ⮞ BROWSER STYLE NAVIGATION VIA SIDE-BUTTONS
        "b4 press ungrabbed" = [ "send_text normal,application __dir_back\\r" ];
        "b5 press ungrabbed" = [ "send_text normal,application __dir_forward\\r" ];
      };

      maps = {
        # 🐈 says ⮞ copy
        "ctrl+c"           = [ "copy_or_interrupt" ];
        "ctrl+v"           = [ "paste_from_clipboard" ];
        # 🐈 says ⮞ copies output of last command
        "ctrl+shift+c"     = [ "copy_selection_or_last_command_output" ];
        # 🐈 says ⮞ copies everything
        #"ctrl+shift+a"     = [ "select_all" ];

        # 🐈 says ⮞ search
        "ctrl+f"           = [ "launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id" ];
        "kitty_mod+f"      = [ "launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id" ];

        # 🐈 says ⮞ windows
        "kitty_mod+enter"  = [ "launch --cwd=current" ];
        "kitty_mod+w"      = [ "close_window" ];
        "kitty_mod+]"      = [ "next_window" ];
        "kitty_mod+["      = [ "previous_window" ];

        # 🐈 says ⮞ tabs
        "kitty_mod+t"      = [ "new_tab" ];
        "kitty_mod+q"      = [ "close_tab" ];
        "kitty_mod+right"  = [ "next_tab" ];
        "kitty_mod+left"   = [ "previous_tab" ];

        # 🐈 says ⮞ reload kitty config
        "kitty_mod+f5"     = [ "reload_config" ];

        # 🐈 says ⮞ scrolling
        "ctrl+up"          = [ "scroll_line_up" ];
        "ctrl+down"        = [ "scroll_line_down" ];
        "ctrl+home"        = [ "scroll_home" ];
        "ctrl+end"         = [ "scroll_end" ];
        "page_up"          = [ "scroll_page_up" ];
        "page_down"        = [ "scroll_page_down" ];

        # 🐈 says ⮞ change font size
        "ctrl+plus"        = [ "change_font_size all +1" ];
        "ctrl+equal"       = [ "change_font_size all +1" ];
        "ctrl+kp_add"      = [ "change_font_size all +1" ];
        "ctrl+minus"       = [ "change_font_size all -1" ];
        "ctrl+underscore"  = [ "change_font_size all -1" ];
        "ctrl+kp_subtract" = [ "change_font_size all -1" ];
        "ctrl+0"           = [ "change_font_size all 0" ];
        "ctrl+kp_0"        = [ "change_font_size all 0" ];
      };



      theme = {
        enable = true;

        foreground = "#D4E0E4";
        background = "#0D1418";

        selection = {
          foreground = "#0D1418";
          background = "#E3B341";
        };

        cursor = {
          color     = "#E3B341";
          textColor = "#0D1418";
        };

        urlColor    = "#68D4E8";

        borders = {
          active    = "#A455D4";
          inactive  = "#29424A";
          bell      = "#E3B341";
        };

        titlebar = {
          wayland   = "system";
          macos     = "system";
        };

        tabBar = {
          activeForeground   = "#0D1418";
          activeBackground   = "#E3B341";
          inactiveForeground = "#9FB4BC";
          inactiveBackground = "#142026";
          background         = "#080E11";
        };

        marks = {
          mark1 = {
            foreground = "#0D1418";
            background = "#E3B341";
          };
          mark2 = {
            foreground = "#0D1418";
            background = "#39A6BD";
          };
          mark3 = {
            foreground = "#0D1418";
            background = "#A455D4";
          };
        };

        colors = {
          normal = {
            black   = "#1B2A30";
            red     = "#D96B7E";
            green   = "#4B9E63";
            yellow  = "#E3B341";
            blue    = "#4A90B8";
            magenta = "#A455D4";
            cyan    = "#39A6BD";
            white   = "#C8D8DE";
          };
          bright = {
            black   = "#354B54";
            red     = "#F28B9C";
            green   = "#72C488";
            yellow  = "#F5D36A";
            blue    = "#6CB6DF";
            magenta = "#C47CF0";
            cyan    = "#68D4E8";
            white   = "#F0F6F8";
          };
        };
      };
    };

  };}
