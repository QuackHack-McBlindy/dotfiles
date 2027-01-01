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
