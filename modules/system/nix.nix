# dotfiles/modules/system/nix.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#    »  ★ QuackHack-McBLindy.com ★ «
{ # 🦆 ⮞ nix configuration
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf elem optional;

  isInstaller = config.this.installer;
  cacheEnabled =
    (!isInstaller) && (elem "cache" config.this.host.modules.services);

  nixCABundle = "/run/nix/ca-bundle.pem";
in {
  config = mkIf (elem "nix" config.this.host.modules.system) {
    documentation.nixos.enable = false;
    nixpkgs.config.allowUnfree = true;
    system.tools.nixos-option.enable = true;

    nix = {
      distributedBuilds = true;

      buildMachines = [{
        protocol          = "ssh";
        hostName          = "desktop";
        sshUser           = "builder";
        sshKey            = "/root/.ssh/id_ed25519_builder";
        system            = "x86_64-linux";
        maxJobs           = 4;
        speedFactor       = 5;
        supportedFeatures = [ "kvm" "big-parallel" ];
        mandatoryFeatures = [ "big-parallel" ];
      }];

      settings =
        {
          keep-outputs     = true;
          keep-derivations = true;

          warn-dirty            = false;
          experimental-features = [ "nix-command" "flakes" "pipe-operators" ];
          auto-optimise-store   = true;
          sandbox               = true;
          log-lines             = 30;
          min-free              = 1073741824;
          max-free              = 8589934592;

          builders-use-substitutes = true;

          allowed-users = [ "@wheel" "pungkula" ]
                       ++ optional config.this.user.builder.enable "builder";
          trusted-users = [ "root" "pungkula" ]
                       ++ optional config.this.user.builder.enable "builder";

          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          ] ++ optional (config.this.host.keys.publicKeys ? cache)
                 config.this.host.keys.publicKeys.cache;

          substituters = [ "https://cache.nixos.org/" ]
                      ++ optional (!isInstaller) "https://cache.lan/";
        }
        // lib.optionalAttrs (!isInstaller) {
          ssl-cert-file = nixCABundle;
        };

      extraOptions = ''
        download-buffer-size = 2097152
        connect-timeout      = 15
        http-connections     = 50
        show-trace           = true
        trace-function-calls = false
      '';

      gc = {
        automatic = true;
        dates     = "weekly";
        options   = "--delete-older-than 7d";
      };
    };

    sops.secrets = mkIf (!isInstaller) {
      id_ed25519_builder = {
        sopsFile = ./../../secrets/id_ed25519_builder.yaml;
        owner    = "root";
        group    = "root";
        mode     = "0400";
      };
    };

    systemd.tmpfiles.rules = mkIf (!isInstaller) [
      "d /run/nix 0755 root root -"
      "C+ /run/nix/ca-bundle.pem 0444 root root - ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"

      "d /root/.ssh 0700 root root -"
      "L+ /root/.ssh/id_ed25519_builder - - - - ${config.sops.secrets.id_ed25519_builder.path}"
    ];

    systemd.paths.build-nix-ca-bundle = mkIf cacheEnabled {
      wantedBy = [ "paths.target" ];
      pathConfig.PathChanged = config.sops.secrets.cache_cert.path;
    };

    systemd.services.build-nix-ca-bundle = mkIf cacheEnabled {
      description = "Combine system trust + cache.lan cert into nix CA bundle";
      wantedBy    = [ "multi-user.target" ];
      requiredBy  = [ "nix-daemon.service" ];
      before      = [ "nix-daemon.service" ];
      after       = [ "sops-install-secrets.service" ];
      wants       = [ "sops-install-secrets.service" ];
      serviceConfig.Type = "oneshot";
      script = ''
        ${pkgs.coreutils}/bin/install -d -m 0755 /run/nix
        ${pkgs.coreutils}/bin/cat ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt \
          > /run/nix/ca-bundle.pem.tmp
        if [ -r "${config.sops.secrets.cache_cert.path}" ]; then
          ${pkgs.coreutils}/bin/cat "${config.sops.secrets.cache_cert.path}" \
            >> /run/nix/ca-bundle.pem.tmp
        fi
        ${pkgs.coreutils}/bin/mv /run/nix/ca-bundle.pem.tmp /run/nix/ca-bundle.pem
        ${pkgs.coreutils}/bin/chmod 0444 /run/nix/ca-bundle.pem
      '';
    };

    systemd.services.clear-log = {
      description = "Clear >1 month-old logs every week";
      serviceConfig = {
        Type      = "oneshot";
        ExecStart = "${pkgs.systemd}/bin/journalctl --vacuum-time=21d";
      };
    };
    systemd.timers.clear-log = {
      wantedBy = [ "timers.target" ];
      partOf   = [ "clear-log.service" ];
      timerConfig.OnCalendar = "weekly UTC";
    };

  };}
