---
title: kitty
description: Auto-generated docs for the kitty module (programs).
---

# kitty

**Category:** `programs`  
**Source:** `modules/programs/kittens/scroll.nix`  
**Auto-enabled:** no

## Enabling

Add `"kitty"` to `config.this.host.modules.programs`:

```nix
this.host.modules.programs = [ "kitty" ];
```

## Source

```nix
# dotfiles/modules/programs/kittens/scroll.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
# 🐈 says ⮞ kittens is scripts for kitty
# 🐈 says ⮞ this script: 
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ 
  config,
  self,
  lib,
  pkgs,
  ...
} : let # 🐈 says ⮞ meoew
in {
  config = lib.mkIf (lib.elem "kitty" config.this.host.modules.programs) {
    programs.kitty = {
      enable = true;

      kittens."scroll_mark" = ''
        from kittens.tui.handler import result_handler
        from kitty.boss import Boss

        def main(args: list[str]) -> None:
            pass

        @result_handler(no_ui=True)
        def handle_result(
            args: list[str], answer: str, target_window_id: int, boss: Boss
        ) -> None:
            w = boss.window_id_map.get(target_window_id)
            if w is not None:
                if len(args) > 1 and args[1] != "prev":
                    w.scroll_to_mark(prev=False)
                else:
                    w.scroll_to_mark()
      '';
    };

  };}
```

## Also declared in `modules/programs/kittens/search.nix`

```nix
# dotfiles/modules/programs/kittens/search.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
# 🐈 says ⮞ kittens is scripts for kitty
# 🐈 says ⮞ this script: 
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ 
  config,
  self,
  lib,
  pkgs,
  ...
} : let
in {
  config = lib.mkIf (lib.elem "kitty" config.this.host.modules.programs) {
    programs.kitty = {
      enable = true;

      kittens."search" = ''
        # Kitty search from https://github.com/trygveaa/kitty-kitten-search
        # License: GPLv3
        
        import json
        import re
        import subprocess
        from gettext import gettext as _
        from pathlib import Path
        from subprocess import PIPE, run
        
        from kittens.tui.handler import Handler
        from kittens.tui.line_edit import LineEdit
        from kittens.tui.loop import Loop
        from kittens.tui.operations import (
            clear_screen,
            cursor,
            set_line_wrapping,
            set_window_title,
            styled,
        )
        from kitty.config import cached_values_for
        from kitty.key_encoding import EventType
        from kitty.typing_compat import KeyEventType, ScreenSize
        
        NON_SPACE_PATTERN = re.compile(r"\S+")
        SPACE_PATTERN = re.compile(r"\s+")
        SPACE_PATTERN_END = re.compile(r"\s+$")
        SPACE_PATTERN_START = re.compile(r"^\s+")
        
        NON_ALPHANUM_PATTERN = re.compile(r"[^\w\d]+")
        NON_ALPHANUM_PATTERN_END = re.compile(r"[^\w\d]+$")
        NON_ALPHANUM_PATTERN_START = re.compile(r"^[^\w\d]+")
        ALPHANUM_PATTERN = re.compile(r"[\w\d]+")
        
        
        def call_remote_control(args: list[str]) -> None:
            subprocess.run(["kitty", "@", *args], capture_output=True)
        
        
        def reindex(
            text: str, pattern: re.Pattern[str], right: bool = False
        ) -> tuple[int, int]:
            if not right:
                m = pattern.search(text)
            else:
                matches = [x for x in pattern.finditer(text) if x]
                if not matches:
                    raise ValueError
                m = matches[-1]
        
            if not m:
                raise ValueError
        
            return m.span()
        
        
        SCROLLMARK_FILE = Path(__file__).parent.absolute() / "scroll_mark.py"
        
        
        class Search(Handler):
            def __init__(
                self, cached_values: dict[str, str], window_ids: list[int], error: str = ""
            ) -> None:
                self.cached_values = cached_values
                self.window_ids = window_ids
                self.error = error
                self.line_edit = LineEdit()
                last_search = cached_values.get("last_search", "")
                self.line_edit.add_text(last_search)
                self.text_marked = bool(last_search)
                self.mode = cached_values.get("mode", "text")
                self.update_prompt()
                self.mark()
        
            def update_prompt(self) -> None:
                self.prompt = "~> " if self.mode == "regex" else "=> "
        
            def init_terminal_state(self) -> None:
                self.write(set_line_wrapping(False))
                self.write(set_window_title(_("Search")))
        
            def initialize(self) -> None:
                self.init_terminal_state()
                self.draw_screen()
        
            def draw_screen(self) -> None:
                self.write(clear_screen())
                if self.window_ids:
                    input_text = self.line_edit.current_input
                    if self.text_marked:
                        self.line_edit.current_input = styled(input_text, reverse=True)
                    self.line_edit.write(self.write, self.prompt)
                    self.line_edit.current_input = input_text
                if self.error:
                    with cursor(self.write):
                        self.print("")
                        for l in self.error.split("\n"):
                            self.print(l)
        
            def refresh(self) -> None:
                self.draw_screen()
                self.mark()
        
            def switch_mode(self) -> None:
                if self.mode == "regex":
                    self.mode = "text"
                else:
                    self.mode = "regex"
                self.cached_values["mode"] = self.mode
                self.update_prompt()
        
            def on_text(self, text: str, in_bracketed_paste: bool = False) -> None:
                if self.text_marked:
                    self.text_marked = False
                    self.line_edit.clear()
                self.line_edit.on_text(text, in_bracketed_paste)
                self.refresh()
        
            def on_key(self, key_event: KeyEventType) -> None:
                if (
                    self.text_marked
                    and key_event.type == EventType.PRESS
                    and key_event.key
                    not in [
                        "TAB",
                        "LEFT_CONTROL",
                        "RIGHT_CONTROL",
                        "LEFT_ALT",
                        "RIGHT_ALT",
                        "LEFT_SHIFT",
                        "RIGHT_SHIFT",
                        "LEFT_SUPER",
                        "RIGHT_SUPER",
                    ]
                ):
                    self.text_marked = False
                    self.refresh()
        
                if self.line_edit.on_key(key_event):
                    self.refresh()
                    return
        
                if key_event.matches("ctrl+u"):
                    self.line_edit.clear()
                    self.refresh()
                elif key_event.matches("ctrl+a"):
                    self.line_edit.home()
                    self.refresh()
                elif key_event.matches("ctrl+e"):
                    self.line_edit.end()
                    self.refresh()
                elif key_event.matches("ctrl+backspace") or key_event.matches("ctrl+w"):
                    before, _ = self.line_edit.split_at_cursor()
        
                    try:
                        start, _ = reindex(before, SPACE_PATTERN_END, right=True)
                    except ValueError:
                        start = -1
        
                    try:
                        space = before[:start].rindex(" ")
                    except ValueError:
                        space = 0
                    self.line_edit.backspace(len(before) - space)
                    self.refresh()
                elif key_event.matches("ctrl+left") or key_event.matches("ctrl+b"):
                    before, _ = self.line_edit.split_at_cursor()
                    try:
                        start, _ = reindex(before, SPACE_PATTERN_END, right=True)
                    except ValueError:
                        start = -1
        
                    try:
                        space = before[:start].rindex(" ")
                    except ValueError:
                        space = 0
                    self.line_edit.left(len(before) - space)
                    self.refresh()
                elif key_event.matches("ctrl+right") or key_event.matches("ctrl+f"):
                    _, after = self.line_edit.split_at_cursor()
                    try:
                        _, end = reindex(after, SPACE_PATTERN_START)
                    except ValueError:
                        end = 0
        
                    try:
                        space = after[end:].index(" ") + 1
                    except ValueError:
                        space = len(after)
                    self.line_edit.right(space)
                    self.refresh()
                elif key_event.matches("alt+backspace") or key_event.matches("alt+w"):
                    before, _ = self.line_edit.split_at_cursor()
        
                    try:
                        start, _ = reindex(before, NON_ALPHANUM_PATTERN_END, right=True)
                    except ValueError:
                        start = -1
                    else:
                        self.line_edit.backspace(len(before) - start)
                        self.refresh()
                        return
        
                    try:
                        start, _ = reindex(before, NON_ALPHANUM_PATTERN, right=True)
                    except ValueError:
                        self.line_edit.backspace(len(before))
                        self.refresh()
                        return
        
                    self.line_edit.backspace(len(before) - (start + 1))
                    self.refresh()
                elif key_event.matches("alt+left") or key_event.matches("alt+b"):
                    before, _ = self.line_edit.split_at_cursor()
        
                    try:
                        start, _ = reindex(before, NON_ALPHANUM_PATTERN_END, right=True)
                    except ValueError:
                        start = -1
                    else:
                        self.line_edit.left(len(before) - start)
                        self.refresh()
                        return
        
                    try:
                        start, _ = reindex(before, NON_ALPHANUM_PATTERN, right=True)
                    except ValueError:
                        self.line_edit.left(len(before))
                        self.refresh()
                        return
        
                    self.line_edit.left(len(before) - (start + 1))
                    self.refresh()
                elif key_event.matches("alt+right") or key_event.matches("alt+f"):
                    _, after = self.line_edit.split_at_cursor()
        
                    try:
                        _, end = reindex(after, NON_ALPHANUM_PATTERN_START)
                    except ValueError:
                        end = 0
                    else:
                        self.line_edit.right(end)
                        self.refresh()
                        return
        
                    try:
                        _, end = reindex(after, NON_ALPHANUM_PATTERN)
                    except ValueError:
                        self.line_edit.right(len(after))
                        self.refresh()
                        return
        
                    self.line_edit.right(end - 1)
                    self.refresh()
                elif key_event.matches("tab"):
                    self.switch_mode()
                    self.refresh()
                elif key_event.matches("up") or key_event.matches("f3"):
                    for match_arg in self.match_args():
                        call_remote_control(["kitten", match_arg, str(SCROLLMARK_FILE)])
                elif key_event.matches("down") or key_event.matches("shift+f3"):
                    for match_arg in self.match_args():
                        call_remote_control(["kitten", match_arg, str(SCROLLMARK_FILE), "next"])
                elif key_event.matches("enter"):
                    self.quit(0)
                elif key_event.matches("esc"):
                    self.quit(1)
        
            def on_interrupt(self) -> None:
                self.quit(1)
        
            def on_eot(self) -> None:
                self.quit(1)
        
            def on_resize(self, screen_size: ScreenSize) -> None:
                self.refresh()
        
            def match_args(self) -> list[str]:
                return [f"--match=id:{window_id}" for window_id in self.window_ids]
        
            def mark(self) -> None:
                if not self.window_ids:
                    return
                text = self.line_edit.current_input
                if text:
                    match_case = "i" if text.islower() else ""
                    match_type = match_case + self.mode
                    for match_arg in self.match_args():
                        try:
                            call_remote_control(
                                ["create-marker", match_arg, match_type, "1", text]
                            )
                        except SystemExit:
                            self.remove_mark()
                else:
                    self.remove_mark()
        
            def remove_mark(self) -> None:
                for match_arg in self.match_args():
                    call_remote_control(["remove-marker", match_arg])
        
            def quit(self, return_code: int) -> None:
                self.cached_values["last_search"] = self.line_edit.current_input
                self.remove_mark()
                if return_code:
                    for match_arg in self.match_args():
                        call_remote_control(["scroll-window", match_arg, "end"])
                self.quit_loop(return_code)
        
        
        def main(args: list[str]) -> None:
            call_remote_control(
                ["resize-window", "--self", "--axis=vertical", "--increment", "-100"]
            )
        
            error = ""
            if len(args) < 2 or not args[1].isdigit():
                error = "Error: Window id must be provided as the first argument."
        
            window_id = int(args[1])
            window_ids = [window_id]
            if len(args) > 2 and args[2] == "--all-windows":
                ls_output = run(["kitty", "@", "ls"], stdout=PIPE)
                ls_json = json.loads(ls_output.stdout.decode())
                current_tab = None
                for os_window in ls_json:
                    for tab in os_window["tabs"]:
                        for kitty_window in tab["windows"]:
                            if kitty_window["id"] == window_id:
                                current_tab = tab
                if current_tab:
                    window_ids = [
                        w["id"] for w in current_tab["windows"] if not w["is_focused"]
                    ]
                else:
                    error = "Error: Could not find the window id provided."
        
            loop = Loop()
            with cached_values_for("search") as cached_values:
                handler = Search(cached_values, window_ids, error)
                loop.loop(handler)
      '';
    };

  };}
```

## Also declared in `modules/programs/kitty.nix`

```nix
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
```
