# dotfiles/modules/services/cache.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#    »  ★ QuackHack-McBLindy.com ★ «
{ # 🦆 ⮞ local binary cache
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkOption types mkIf;
  cfg = config.modules.services.nixCache;
in {
  options.modules.services.nixCache = {
    port = mkOption { type = types.port; default = 10000; };
    user = mkOption { type = types.str;  default = "harmonia"; };
    publicKey = mkOption {
      type = types.str;
      default = "cache:/pbj1Agw2OoSSDcClS69RHa1aNcwwTOX3GIEGKYwPc=";
    };
    secretsPath = mkOption { type = types.path; default = ./../../secrets; };
  };

  config = mkIf (lib.elem "cache" config.this.host.modules.services) {
    services.harmonia = mkIf (!config.this.installer) {
      cache = {
        enable = true;
        signKeyPaths = [ config.sops.secrets.nix_cache_private_key.path ];
        settings.bind = "127.0.0.1:${toString cfg.port}";
      };
    };

    networking.firewall.allowedTCPPorts = [ 80 443 ];
    networking.hosts."127.0.0.1" = [ "cache.lan" "cache" ];

    sops.secrets = mkIf (!config.this.installer) {
      nix_cache_public_key = {
        sopsFile = cfg.secretsPath + "/nixcache_public_desktop.yaml";
        #owner = cfg.user; group = cfg.user; mode = "0444";
        owner = "root"; group = "root"; mode = "0444";
      };
      nix_cache_private_key = {
        sopsFile = cfg.secretsPath + "/nixcache_private_desktop.yaml";
        owner = "root"; group = "root"; mode = "0440";
      };
      cache_cert = {
        sopsFile = cfg.secretsPath + "/cache_cert.yaml";
        owner = "nginx";
        group = "nginx";
        mode  = "0400";
      };
      cache_key = {
        sopsFile = cfg.secretsPath + "/cache_key.yaml";
        owner = "root";
        group = "nginx";
        mode  = "0440";
      };
    };

    systemd.tmpfiles.rules = mkIf (!config.this.installer) [
      "d /etc/nginx/ssl 0750 root nginx -"
      "L+ /etc/nginx/ssl/cert.pem - - - - ${config.sops.secrets.cache_cert.path}"
      "L+ /etc/nginx/ssl/key.pem  - - - - ${config.sops.secrets.cache_key.path}"
    ];

    services.nginx = mkIf (!config.this.installer) {
      enable = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
      virtualHosts."cache" = {
        serverName = "cache cache.lan _";
        forceSSL = true;
        enableACME = false;
        sslCertificate = "/etc/nginx/ssl/cert.pem";
        sslCertificateKey = "/etc/nginx/ssl/key.pem";
        locations."/".proxyPass = "http://127.0.0.1:${toString cfg.port}";
      };
    };

    systemd.services.nginx = {
      after    = [ "harmonia.service" "sops-install-secrets.service" ];
      wants    = [ "sops-install-secrets.service" ];
      requires = [ "harmonia.service" ];
    };

  };}
