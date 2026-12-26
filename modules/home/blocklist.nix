# dotfiles/modules/home/blocklist.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
in {
  file.".blocklist.txt" = ''
    ||porn.example.com^
    ||gambling-site.com^
    0.0.0.0 localadvert.local
    ||prenumerera.expressen.se/teckna/exp-premium-1-v-gratis-intern-sajt/?team=egna+kanaler&salesChannel=egna+siter&source=site&medium=banner&details=1WFREE
    ||prenumerera.expressen.se/teckna/exp-premium-1-v-gratis-intern-sajt/?team=egna+kanaler^
    ||www.di.se/brandstudio/bovra/bovra-bygger-digital-infrastruktur-som-revolutionerar-husagandet/^

   '';}
