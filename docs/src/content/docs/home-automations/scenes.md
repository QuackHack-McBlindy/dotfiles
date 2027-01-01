---
title: Scenes
description: Scene definitions.
---
 
**Source:** `modules/scenes.nix`  


This file is imported by modules/myHouse.nix

See <a href="https://quackhack-mcblindy.github.io/zigduck">Zigduck documentation</a> for in-depth documentation.<br>


<br>

## Source

<!--- HOME_SCENES_START --->
```nix
# dotfiles/modules/scenes.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
# 🦆 ⮞ my house! » ★ Zigduck ★ «
{ #  » ★ github.com/QuackHack-McBlindy/zigduck ★ «
  config,
  lib,
  ...
} : let

    # 🦆 ⮞ SCENES ⮜
    scenes = {
          # 🦆 says ⮞ Scene name
          "Chill Scene"         = {
              # 🦆 says ⮞ alternative wordz for da scene
              _aliases          = [ "chill" ];
              # 🦆 says ⮞ device friendly name & state
              "PC"              = { state = "ON"; brightness = 200; color = { hex = "#8A2BE2"; }; };
              "Golvet"          = { state = "ON"; brightness = 200; color = { hex = "#40E0D0"; }; };
              "Uppe"            = { state = "ON"; brightness = 200; color = { hex = "#FF69B4"; }; };
              "Spotlight kök 1" = { state = "OFF"; brightness = 200; color = { hex = "#FFD700"; }; };
              "Spotlight Kök 2" = { state = "OFF"; brightness = 200; color = { hex = "#FF8C00"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 200; color = { hex = "#00CED1"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 200; color = { hex = "#9932CC"; }; };
              "Bloom"           = { state = "ON"; brightness = 200; color = { hex = "#FFB6C1"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
          };

          "Green D"             = {
              _aliases        = [ "devil" "devils" "löven" ];
              "Golvet"          = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Uppe"            = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Spotlight kök 1" = { state = "OFF"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Spotlight Kök 2" = { state = "OFF"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Bloom"           = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
          };

          "kitchenInstant"      = {
              _aliases          = [ "instant" "direkt" ];
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#7852A9"; }; };
              "Kök Bänk Slinga" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight Kök 2" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight kök 1" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
          };

          "kitchenGreenInstant" = {
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#00FF00"; }; };
              "Kök Bänk Slinga" = { state = "ON"; brightness = 254; color = { hex = "#00FF00"; }; };
              "Spotlight Kök 2" = { state = "ON"; brightness = 254; color = { hex = "#00FF00"; }; };
              "Spotlight kök 1" = { state = "ON"; brightness = 254; color = { hex = "#00FF00"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
          };

          # 🦆 says ⮞ veeeery slow turn off kitchen
          "kitchenFadeOff"      = {
              _aliases          = [ "fade" "tona" ];
              "Golvet"          = { state = "OFF"; transition = 180; };
              "Kök Bänk Slinga" = { state = "OFF"; transition = 180; };
              "PC"              = { state = "OFF"; transition = 180; };
              "Spotlight Kök 2" = { state = "OFF"; transition = 180; };
              "Spotlight kök 1" = { state = "OFF"; transition = 180; };
              "Uppe"            = { state = "OFF"; transition = 180; };
          };

          "dark"                = { # 🦆 says ⮞ eat darkness... lol YO! You're as blind as me now! HA HA!
              "Bloom"           = { state = "OFF"; transition = 13; };
              "Dörrslinga"      = { state = "OFF"; transition = 13; };
              "Golvet"          = { state = "OFF"; transition = 13; };
              "Kök Bänk Slinga" = { state = "OFF"; transition = 13; };
              "PC"              = { state = "OFF"; transition = 13; };
              "Rustning"        = { state = "OFF"; transition = 13; };
              "Spotlight Kök 2" = { state = "OFF"; transition = 13; };
              "Spotlight kök 1" = { state = "OFF"; transition = 13; };
              "Sänggavel"       = { state = "OFF"; transition = 13; };
              "Tak Hall"        = { state = "OFF"; transition = 13; };
              "Taket Sovrum 1"  = { state = "OFF"; transition = 13; };
              "Taket Sovrum 2"  = { state = "OFF"; transition = 13; };
              "Uppe"            = { state = "OFF"; transition = 13; };
              "Vägg"            = { state = "OFF"; transition = 13; };
              "WC 1"            = { state = "OFF"; transition = 13; };
              "WC 2"            = { state = "OFF"; transition = 13; };
              "Takkrona 1"      = { state = "OFF"; transition = 13; };
              "Takkrona 2"      = { state = "OFF"; transition = 13; };
              "Takkrona 3"      = { state = "OFF"; transition = 13; };
              "Takkrona 4"      = { state = "OFF"; transition = 13; };
              "TV Play Strip"   = { state = "OFF"; transition = 13; };
              "TV Play 1"       = { state = "OFF"; transition = 13; };
              "TV Play 2"       = { state = "OFF"; transition = 13; };
              "TV Play 3"       = { state = "OFF"; transition = 13; };
              "TV Play 4"       = { state = "OFF"; transition = 13; };
              "Play Top L"      = { state = "OFF"; transition = 13; };
              "Play Top R"      = { state = "OFF"; transition = 13; };
          };

          "dark-fast"           = { # 🦆 says ⮞ eat darkness... NAO!
              "Bloom"           = { state = "OFF"; };
              "Dörrslinga"      = { state = "OFF"; };
              "Golvet"          = { state = "OFF"; };
              "Kök Bänk Slinga" = { state = "OFF"; };
              "PC"              = { state = "OFF"; };
              "Rustning"        = { state = "OFF"; };
              "Spotlight Kök 2" = { state = "OFF"; };
              "Spotlight kök 1" = { state = "OFF"; };
              "Sänggavel"       = { state = "OFF"; };
              "Tak Hall"        = { state = "OFF"; };
              "Taket Sovrum 1"  = { state = "OFF"; };
              "Taket Sovrum 2"  = { state = "OFF"; };
              "Uppe"            = { state = "OFF"; };
              "Vägg"            = { state = "OFF"; };
              "WC 1"            = { state = "OFF"; };
              "WC 2"            = { state = "OFF"; };
              "Takkrona 1"      = { state = "OFF"; };
              "Takkrona 2"      = { state = "OFF"; };
              "Takkrona 3"      = { state = "OFF"; };
              "Takkrona 4"      = { state = "OFF"; };
              "TV Play Strip"   = { state = "OFF"; };
              "TV Play 1"       = { state = "OFF"; };
              "TV Play 2"       = { state = "OFF"; };
              "TV Play 3"       = { state = "OFF"; };
              "TV Play 4"       = { state = "OFF"; };
              "Play Top L"      = { state = "OFF"; };
              "Play Top R"      = { state = "OFF"; };
          };

          "max"                 = { # 🦆 says ⮞ let there be light
              _aliases          = [ "maxa" ];
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#7852A9"; }; };
              "Kök Bänk Slinga" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "PC"              = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight Kök 2" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight kök 1" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Tak Hall"        = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Vägg"            = { state = "ON"; brightness = 1; }; # 🦆 says ⮞ 1% bright enuff on dis qwackit...
              "WC 1"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "WC 2"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "TV Play Strip"   = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 1"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 2"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 3"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 4"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "Play Top L"      = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "Play Top R"      = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
          };

          "Living Cealing 1"    = { # 🦆 says ⮞ makin' living scene dat eazy ?!
              _aliases        = [ "ett" ];
              "Takkrona 1"      = { state = "ON"; brightness = 240; transition = 12; color = { hex = "#FF1744"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 220; transition = 17; color = { hex = "#FFEA00"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; transition = 22; color = { hex = "#00E676"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 180; transition = 27; color = { hex = "#2979FF"; }; };
          };
          "Living Cealing 2"    = { # 🦆⮞call "Living Cealing 1", sleep 15, "Living Cealing 2", sleep 15. "Living Cealing 3"
              _aliases        = [ "två" ];
              "Takkrona 1"      = { state = "ON"; brightness = 182; transition = 9; color = { hex = "#2979FF"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; transition = 11; color = { hex = "#00E676"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 220; transition = 18; color = { hex = "#FFEA00"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 240; transition = 26; color = { hex = "#FF1744"; }; };
          };
          "Living Cealing 3"    = {
              _aliases        = [ "tre" ];
              "Takkrona 1"      = { state = "ON"; brightness = 200; transition =  8; color = { hex = "#B71C1C"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 220; transition = 14; color = { hex = "#1B5E20"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 240; transition = 20; color = { hex = "#0D47A1"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 200; transition = 26; color = { hex = "#4A148C"; }; };
          };

          "Rainforest"          = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF1744"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 180; color = { hex = "#2E7D32"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#1B5E20"; }; };
              "PC"              = { state = "ON"; brightness = 220; color = { hex = "#00ACC1"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#FF6D00"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#FF4081"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 160; color = { hex = "#2E7D32"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 120; color = { hex = "#1B5E20"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFD54F"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 220; color = { hex = "#81C784"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#66BB6A"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 180; color = { hex = "#43A047"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 160; color = { hex = "#2E7D32"; }; };
          };

          "Galaxy"              = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FFD54F"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 140; color = { hex = "#4A148C"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#12002B"; }; };
              "PC"              = { state = "ON"; brightness = 200; color = { hex = "#7B1FA2"; }; };
              "Rustning"        = { state = "ON"; brightness = 120; color = { hex = "#0D47A1"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 220; color = { hex = "#FF80AB"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 120; color = { hex = "#4A148C"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 100; color = { hex = "#311B92"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#E1BEE7"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 200; color = { hex = "#7B1FA2"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 180; color = { hex = "#6A1B9A"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 160; color = { hex = "#4A148C"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 140; color = { hex = "#311B92"; }; };
          };

          "Festival"            = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF1744"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 254; color = { hex = "#FF9100"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#FFEA00"; }; };
              "PC"              = { state = "ON"; brightness = 254; color = { hex = "#00E676"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#00E5FF"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#D500F9"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 220; color = { hex = "#FF1744"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 220; color = { hex = "#FF9100"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFEA00"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 254; color = { hex = "#651FFF"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 254; color = { hex = "#D500F9"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 254; color = { hex = "#F50057"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 254; color = { hex = "#FF1744"; }; };
          };

          "Sunset"              = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF3D00"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 200; color = { hex = "#FF6E40"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#4E342E"; }; };
              "PC"              = { state = "ON"; brightness = 240; color = { hex = "#FFAB40"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#FFC107"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#FF4081"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 160; color = { hex = "#7E57C2"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 120; color = { hex = "#3F51B5"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFD180"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 240; color = { hex = "#FF8A80"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 220; color = { hex = "#FF80AB"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; color = { hex = "#CE93D8"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 180; color = { hex = "#9FA8DA"; }; };
          };

          "Underwater"          = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF6E40"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 160; color = { hex = "#006064"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#002F4A"; }; };
              "PC"              = { state = "ON"; brightness = 220; color = { hex = "#0091EA"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#18FFFF"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 240; color = { hex = "#64FFDA"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 140; color = { hex = "#01579B"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 110; color = { hex = "#003366"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#84FFFF"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 220; color = { hex = "#00ACC1"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#00838F"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 180; color = { hex = "#00695C"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 160; color = { hex = "#26A69A"; }; };
          };

          "tv-area1"          = {
              _aliases        = [ "tv1" "tv area 1" "tv area ett" ];
              "TV Play Strip" = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.6321 0.2678 ]; }; transition = 15; };
              "TV Play 1"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.1491 0.3012 ]; }; transition = 15; };
              "TV Play 2"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.2654 0.6680 ]; }; transition = 15; };
              "TV Play 3"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.4995 0.4697 ]; }; transition = 15; };
              "TV Play 4"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.2293 0.0945 ]; }; transition = 15; };
              "Play Top L"    = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.6187 0.3687 ]; }; transition = 15; };
              "Play Top R"    = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.1611 0.5294 ]; }; transition = 15; };
          };

          "tv-area2"          = {
              _aliases        = [ "tv2" "tv area 2" "tv area två" ];
              "TV Play Strip" = { state = "ON"; brightness = 254; hue = 56100; sat = 250; color = { xy = [ 0.3824 0.1600 ]; }; transition = 15; };
              "TV Play 1"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.1682 0.0410 ]; }; transition = 15; };
              "TV Play 2"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.1532 0.0475 ]; }; transition = 15; };
              "TV Play 3"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.2746 0.1320 ]; }; transition = 15; };
              "TV Play 4"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.4088 0.5170 ]; }; transition = 15; };
              "Play Top L"    = { state = "ON"; brightness = 254; hue = 56100; sat = 250; color = { xy = [ 0.2255 0.3299 ]; }; transition = 15; };
              "Play Top R"    = { state = "ON"; brightness = 254; hue = 56100; sat = 250; color = { xy = [ 0.1670 0.3520 ]; }; transition = 15; };
          };

          "tv-area3"          = {
              _aliases        = [ "tv3" "tv area 3" "tv area tre" ];
              "TV Play Strip" = { state = "ON"; brightness = 254; color = { xy = [ 0.7006 0.2993 ]; }; transition =  2; };
              "TV Play 1"     = { state = "ON"; brightness = 210; color = { xy = [ 0.5530 0.4100 ]; }; transition =  4; };
              "TV Play 2"     = { state = "ON"; brightness = 254; color = { xy = [ 0.4432 0.5151 ]; }; transition =  6; };
              "TV Play 3"     = { state = "ON"; brightness = 200; color = { xy = [ 0.1700 0.7000 ]; }; transition =  8; };
              "TV Play 4"     = { state = "ON"; brightness = 254; color = { xy = [ 0.1700 0.3400 ]; }; transition = 10; };
              "Play Top L"    = { state = "ON"; brightness = 220; color = { xy = [ 0.1350 0.0400 ]; }; transition = 12; };
              "Play Top R"    = { state = "ON"; brightness = 254; color = { xy = [ 0.2654 0.1080 ]; }; transition = 14; };
          };
    };

in {
  scenes = scenes;
}
```
<!--- HOME_SCENES_END --->

<br>

