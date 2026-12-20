# dotfiles/options/home.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
  inherit (lib)
    types
    mkOption
    mkEnableOption;

  flakeRoot = config.this.user.me.dotfilesDir;
  homeBase  = config.this.user.me.dotfilesDir + "/home";
in {

  options = {
    file = mkOption {
      type = types.attrsOf (types.either types.lines types.path);
      default = {};
      description = "Files to create directly under ${homeBase} (string content or a store path to copy).";
    };

    copy = mkOption {
      type = types.attrsOf (types.either types.lines types.path);
      default = {};
      description = "Files to create under ${homeBase} that are COPIED (not symlinked) into the user's home when mirroring. Use for git-tracked dirs pushed to remotes that can't read /nix/store.";
    };

    link = mkOption {
      type = types.attrsOf types.path;
      default = {};
      description = "Files/directories to symlink under ${homeBase} (paths or store paths)";
    };

    this.home = mkOption {
      type = types.path;
      description = "Directory to mirror to home directory";
    };

  };}
