---
title: Home Directory
description: The Home module and home directory management.
---
 
**Source:** `modules/home.nix`  

All files in the directory set with `config.this.home` are automatically symlinked to the users home directory.<br>

## **Example**


```nix
{
  this.home = ./../../home;
}
```

This means any files in `home/` (in the flakes root) will end up in the users home directory.<br>


<br>

## **Create files using Nix**

Users can also create files using Nix expressions.<br>


## **Example**

```nix
{
  file.".hushlogin" = ''
    # 🦆 says ⮞ The mere presence of this file in the home directory disables the system copyright notice, the date and time of the last login, the message of the day as well as other information that may otherwise appear on login.
  '';  
}  
```



<br>

## Source

<!--- HOME_START --->
```nix
# dotfiles/modules/home.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 ⮞ /home/ management
  config,
  lib,
  pkgs,
  ...
} : with lib;
let
  flakeRoot = config.this.user.me.dotfilesDir;
  homeBase  = config.this.user.me.dotfilesDir + "/home";
  sanitize  = path:
    replaceStrings ["/"] ["-"] (removePrefix "/" (removePrefix "./" path));


  # 🦆 duck say ⮞ Create a home, yo!
  mkUserLinks = user: baseDir: let
    userHome  = config.users.users.${user}.home;
    storePath = builtins.path {
      path = baseDir;
      name = "home-manifest";
    };
  in ''
    echo "🦆 duck say ⮞ Mirroring home directory for ${user}"

    find ${storePath} -type f -print0 | while IFS= read -r -d $'\0' src; do
      rel_path="''${src#${storePath}/}"

      # 🦆 strip .sh for scripts in bin/
      if [[ "$rel_path" == bin/*.sh ]]; then
        rel_path="''${rel_path%.sh}"
      fi

      target="${userHome}/''${rel_path}"
      dir="$(dirname "$target")"

      mkdir -vp "$dir"

      [[ -e "$target" && ! -L "$target" ]] && mv -f "$target" "$target.backup"
      ln -vsfn "$src" "$target"
      chown -h ${user}:users "$target"

      echo "🦆 duck say ⮞ Linked: $rel_path"
    done
  '';


  # 🦆 duck say ⮞ Create files from root of flake!
  mkFlakeLinks = user: flakeRoot: let
    userHome  = config.users.users.${user}.home;
    storePath = builtins.path {
      path = flakeRoot;
      name = "home-manifest";
    };
  in ''
    echo "🦆 duck say ⮞ Mirroring home directory for ${user}"

    find ${storePath} -type f -print0 | while IFS= read -r -d $'\0' src; do
      rel_path="''${src#${storePath}/}"

      # 🦆 strip .sh for scripts in bin/
      if [[ "$rel_path" == bin/*.sh ]]; then
        rel_path="''${rel_path%.sh}"
      fi

      target="${userHome}/''${rel_path}"
      dir="$(dirname "$target")"

      mkdir -vp "$dir"

      [[ -e "$target" && ! -L "$target" ]] && mv -f "$target" "$target.backup"
      ln -vsfn "$src" "$target"
      chown -h ${user}:users "$target"

      echo "🦆 duck say ⮞ Linked: $rel_path"
    done
  '';
in {

  config = mkMerge [
    {
      system.activationScripts.simpleFiles = {
        text = concatStringsSep "\n" (mapAttrsToList (path: content:
          let
            fullPath = "${config.users.users.${config.this.user.me.name}.home}/${path}";
            dir      = dirOf fullPath;
            username = config.this.user.me.name;

            isStore =
              builtins.isPath content
              || builtins.getContext content != {};

            src =
              if isStore
              then toString content
              else toString (pkgs.writeText "file-${sanitize path}" content);

            mode = if isStore then "644" else "600";
          in ''
            ${pkgs.coreutils}/bin/mkdir -p "${dir}"
            ${pkgs.coreutils}/bin/install \
              -o "${username}" \
              -g "users" \
              -m "${mode}" \
              "${src}" \
              "${fullPath}"

            ${pkgs.coreutils}/bin/echo "🦆 duck say ⮞ Created file: ${fullPath}"
          ''
        ) config.file);

        deps = [ "users" ];
      };


      system.activationScripts.simpleLinks = let
        username = config.this.user.me.name;
        mkLink = path: source:
          let
            fullPath = "${homeBase}/${path}";
            dir = dirOf fullPath;
          in ''
            mkdir -p "${dir}"
            if [[ -e "${fullPath}" && ! -L "${fullPath}" ]]; then
              mv -f "${fullPath}" "${fullPath}.backup"
            fi
            ln -vsfn "${toString source}" "${fullPath}"
            chown -h "${username}:users" "${fullPath}"
            echo "🦆 duck say ⮞ Linked: ${fullPath} -> ${toString source}"
          '';
      in {
        text = concatStringsSep "\n" (mapAttrsToList mkLink config.link);
        deps = [];
      };

    }

    (mkIf (config.this.home != null) {
      system.activationScripts.home-mirror = {
        text = ''
          #!/usr/bin/env bash
          set -euo pipefail
          ${mkUserLinks config.this.user.me.name config.this.home}
        '';
        deps = [ "users" ];
      };

      system.activationScripts.copyFiles = {
        text = concatStringsSep "\n" (mapAttrsToList (path: content:
          let
            fullPath = "${config.users.users.${config.this.user.me.name}.home}/${path}";
            dir      = dirOf fullPath;
            username = config.this.user.me.name;

            isStore = builtins.isPath content || builtins.getContext content != {};
            src     = if isStore
                      then toString content
                      else toString (pkgs.writeText "copy-${sanitize path}" content);
            mode    = if isStore then "644" else "600";
          in ''
            mkdir -p "${dir}"
            rm -f "${fullPath}"
            cp -fL "${src}" "${fullPath}"
            chown "${username}:users" "${fullPath}"
            chmod ${mode} "${fullPath}"
            echo "🦆 duck say ⮞ Copied directly to home: ${fullPath}"
          ''
        ) config.copy);
        deps = [ "users" ];
      };


      # 🦆 say ⮞ Set user variiables quack
      environment.variables = {
        BROWSER = "firefox-esr";
        EDITOR = "gnome-text-editor";
        TERMINAL = "kitty";
        FILE_MANAGER = "thunar";

        QT_QPA_PLATFORMTHEME = "gtk4";
        QT_SCALE_FACTOR = "1";
        MOZ_ENABLE_WAYLAND = "1";
        QT_QPA_PLATFORM = "wayland";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
        QT_AUTO_SCREEN_SCALE_FACTOR = "1";
        CLUTTER_BACKEND = "wayland";
        XDG_SESSION_TYPE = "wayland";
        GTK_USE_PORTAL = "1";
        XDG_CACHE_HOME = "\${HOME}/.cache";
        XDG_CONFIG_HOME = "\${HOME}/.config";
        XDG_BIN_HOME = "\${HOME}/dotfiles/home/bin";
        XDG_DATA_HOME = "\${HOME}/.local/share";
        NIX_PATH = lib.mkForce "nixpkgs=flake:nixpkgs";

      };
    })

  ];}
```
<!--- HOME_END --->

<br>

