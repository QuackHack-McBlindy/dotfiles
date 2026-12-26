# dotfiles/options/this.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  pkgs,
  ...
} : let
  inherit (lib)
    types
    mkOption
    mkEnableOption;

  cfg = config.this.theme;
  themePath = ./../modules/themes/css + "/${cfg.name}";
in {
  options.this = {

    #=== 🦆 duck say ⮞ TODO REMOVE =========================#
    installer = mkOption {
      type = types.bool;
      default = false;
      example = true;
      description = "Whether this system is used as an installer.";
    };

    #=== 🦆 duck say ⮞ USER ================================#
    user = mkOption {
      type = types.submodule {
        options = {

          enable = mkEnableOption "user configurations";

          #============== 🦆 duck say ⮞ ME ==================#
          me = {
            name = mkOption {
              type = types.str;
              default = "pungkula";
              example = "myUsername";
              description = "Primary admin username";
            };

            hashedPassword = mkOption {
              type = types.str;
              default = "$y$j9T$m8hPD36i1VMaO5rurbZ4j0$KpzQyat.F6NoWFKpisEj77TvpN2wBGB8ezd26QoKDj6";
              description = "Hashed password for main user, create one with mkpw";
            };

            extraGroups = mkOption {
              type = types.listOf types.str;
              default = [
                "networkmanager"
                "wheel"
                "dialout"
                "docker"
                "dockeruser"
                "users"
                "pungkula"
                "adbusers"
                "audio"
                "at"
              ];
              description = "Extra groups for main user";
            };

            repo = mkOption {
              type = types.str;
              default = "git@github.com:QuackHack-McBlindy/dotfiles.git";
              example = "git@github.com/myUsername/dotfiles.git";
              description = "The users GitHub dotfiles repository";
            };

            discord = mkOption {
              type = types.str;
              default = "";
              example = "https://discordapp.com/users/675530282849533952";
              description = "Discord profile URL. Used for contact information in for example the README";
            };

            matrix = mkOption {
              type = types.str;
              default = "";
              example = "https://matrix.to/#/#my-matrix-room:matrix.org";
              description = "Matrix profile URL. Used for contact information in for example the README";
            };

            email = mkOption {
              type = types.str;
              default = "quackhack@protonmail.com";
              example = "quackhack@protonmail.com";
              description = "Email address. Used for contact information in for example the README";
            };

            dotfilesDir = mkOption {
              type = types.str;
              default = "/home/${config.this.user.me.name}/dotfiles";
              example = "/home/myUsername/dotfiles";
              description = "Path of the users flake directory";
            };

            mobileDevices = mkOption {
              type = types.attrsOf (types.submodule {
                options = {
                  wgip = mkOption {
                    type = types.str;
                    description = "WireGuard IP address for the device";
                  };

                  pubkey = mkOption {
                    type = types.str;
                    description = "WireGuard public key for the device";
                  };
                };
              });

              default = {
                iphone = {
                  wgip = "10.0.0.7";
                  pubkey = "UFB0T1Y/uLZi3UBtEaVhCi+QYldYGcOZiF9KKurC5Hw=";
                };

                tablet = {
                  wgip = "10.0.0.8";
                  pubkey = "ETRh93SQaY+Tz/F2rLAZcW7RFd83eofNcBtfyHCBWE4=";
                };
              };

              description = "Mapping of mobile devices to their WireGuard configurations.";
            };
          };

          #============== 🦆 duck say ⮞ BUILDER =============#
          builder = {
            enable = mkOption {
              type = types.bool;
              default = false;
              description = "Enable Nix OS builder user";
            };

            sshKeys = mkOption {
              type = types.listOf types.str;
              default = [];
              description = "Authorized SSH public keys for remote builder user";
            };
          };

          #============== 🦆 duck say ⮞ YUBIKEY ==============#
          yubikey = {
            enable = mkOption {
              type = types.bool;
              default = false;
              description = "Enable YubiKey and PAM authentication";
            };
          };

          #============== 🦆 duck say ⮞ I18N =================#
          i18n = mkOption {
            type = types.nullOr types.str;
            default = "sv_SE.UTF-8";
            example = "sv_SE.UTF-8";
            description = "Specifies the locale, enabling locate, timeZone, and console keymap configurations";
          };
        };
      };

      default = {};
      description = "User configuration settings";
    };

    #=== 🦆 duck say ⮞ HOST ================================#
    host = {

      system = mkOption {
        type = types.str;
        example = "x86_64-linux";
        default = "x86_64-linux";
        description = "System architecture for the host. Available options are: x86_64-linux or aarch64-linux";
      };

      hostname = mkOption {
        type = types.str;
        example = "desktop";
        default = "nix";
        description = "System hostname";
      };

      headless = mkOption {
        type = types.bool;
        example = true;
        default = false;
        description = "Wether this host is a headless server";
      };

      interface = mkOption {
        type = types.listOf types.str;
        example = [ "enp119s0" ];
        default = [ "eth0" ];
        description = "Network interfaces to configure";
      };

      ip = mkOption {
        type = types.nullOr types.str;
        example = "192.168.1.100";
        default = null;
        description = "IP address to bind host to";
      };

      wgip = mkOption {
        type = types.nullOr types.str;
        example = "10.10.10.10";
        default = null;
        description = "WireGuard peer IP address";
      };

      openTCP = mkOption {
        type = types.listOf types.port;
        default = [];
        example = [ 8080 3000 ];
        description = "Extra TCP ports to open in the firewall";
      };

      openUDP = mkOption {
        type = types.listOf types.port;
        default = [];
        example = [ 19132 ];
        description = "Extra UDP ports to open in the firewall";
      };

      boot = mkOption {
        type = types.attrs;
        default = {};
        description = ''
          Raw NixOS `boot.*` options.
        '';
      };

      #============== 🦆 duck say ⮞ MODULES ================#
      modules = {
        hardware = mkOption {
          type = types.listOf types.str;
          example = [ "cpu/intel" "gpu/amd" ];
          default = [];
          description = "Hardware configuration modules to enable";
        };

        system = mkOption {
          type = types.listOf types.str;
          example = [ "nix" "pkgs" "gnome" ];
          default = [];
          description = "System-level modules to enable (e.g., desktop environments)";
        };

        networking = mkOption {
          type = types.listOf types.str;
          example = [ "default/wireless" "caddy" ];
          default = [];
          description = "Networking modules to enable";
        };

        services = mkOption {
          type = types.listOf types.str;
          example = [ "ssh" "pairdrop" ];
          default = [];
          description = "Service modules to enable";
        };

        programs = mkOption {
          type = types.listOf types.str;
          example = [ "default" "thunar" ];
          default = [];
          description = "Program modules to enable";
        };

        virtualisation = mkOption {
          type = types.listOf types.str;
          example = [ "docker" "vm" ];
          default = [];
          description = "Virtualisation modules to enable";
        };
      };

      #============== 🦆 duck say ⮞ KEYS ===================#
      keys = {
        privateKeys = mkOption {
          type = types.attrsOf types.str;
          example = {};
          default = {};
          description = "Private keys paths";
        };

        publicKeys = mkOption {
          type = types.attrsOf types.str;
          example = {
            host = "ssh-ed25519 AAAAC3...";
            ssh = "ssh-ed25519 AAAAC3...";
            age = "age16u...";
            wireguard = "Oq0Za...";
          };
          default = {};
          description = "Public keys configuration";
        };
      };
    };

    theme = {
      name = mkOption {
        type = types.str;
        default = "crazy.css"; # 🦆 duck say ⮞ duckz idea of a good joke... lol
        description = "Active theme file name";
        apply = v:
          if ! builtins.pathExists (./../modules/themes/css + "/${v}")
          then throw "Theme ${v} not found in ${toString ./../modules/themes/css}"
          else v;
        };

      wallpaper = mkOption {
        type = types.path;
        default = ./../home/.config/.wallpaper.png;
        description = "Path to wallpaper";
      };

      styles = mkOption {
        type = types.path;
        readOnly = true;
        default = themePath;
        description = "Resolved path to theme CSS file";
      };

      # 🦆 duck say ⮞ Icon options
      iconTheme = mkOption {
        type = types.submodule {
          options = {
            name = mkOption {
              type = types.str;
              default = "Adwaita";
              description = "Icon theme name";
            };
            package = mkOption {
              type = types.package;
              default = pkgs.adwaita-icon-theme;
              description = "Package providing the icon theme";
            };
          };
        };
        default = {};
      };

      # 🦆 duck say ⮞ cursor options
      cursorTheme = mkOption {
        type = types.submodule {
          options = {
            name = mkOption {
              type = types.str;
              default = "Adwaita";
              description = "Cursor theme name";
            };
            package = mkOption {
              type = types.package;
              default = pkgs.adwaita-icon-theme;
              description = "Package providing the cursor theme";
            };
            size = mkOption {
              type = types.int;
              default = 24;
              description = "Cursor size in pixels";
            };
          };
        };
        default = {};
      };

      # 🦆 duck say ⮞ font options
      fonts = mkOption {
        type = types.submodule {
          options = {
            system = mkOption {
              type = types.str;
              default = "DejaVu Sans";
              description = "System UI font family";
            };

            monospace = mkOption {
              type = types.str;
              default = "DejaVu Sans Mono";
              description = "Monospace font family";
            };

            packages = mkOption {
              type = types.listOf types.package;
              default = [];
              description = "Font packages to install";
            };
          };
        };
        default = {};
      };
    };

  };}
