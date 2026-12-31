---
title: dns
description: Auto-generated docs for the dns module (networking).
---

# dns

**Category:** `networking`  
**Source:** `modules/networking/dns.nix`  
**Auto-enabled:** no

## Enabling

Add `"dns"` to `config.this.host.modules.networking`:

```nix
this.host.modules.networking = [ "dns" ];
```

## Source

```nix
# dotfiles/modules/networking/dns.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 say ⮞ DNS
  config,
  lib,
  pkgs,
  hosts,
  devices,
  ...
} : {
    config = lib.mkIf (lib.elem "dns" config.this.host.modules.networking) {
        environment.systemPackages = [ pkgs.cacert ];
        security.pki.certificates = [
            (builtins.readFile "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt")
        ];

        services.unbound = {
            enable = true;
            settings = {
                remote-control.control-enable = true;
                server = {
                    interface = [ "127.0.0.1" ];
                    port = 5335;
                    access-control = [ "127.0.0.1 allow" "192.168.1.0/24 allow" ];
                    harden-glue = true;
                    harden-dnssec-stripped = true;
                    use-caps-for-id = false;
                    prefetch = true;
                    edns-buffer-size = 1232;
                    hide-identity = true;
                    hide-version = true;

                    local-zone = map (name: "${name}.lan static")
                                    (lib.attrNames (hosts // devices));

                    local-data =
                      lib.concatMap
                        (name: let ip = (hosts // devices).${name}.ip; in [
                          "\"${name}.lan 3600 IN A ${ip}\""
                          "\"*.${name}.lan 3600 IN A ${ip}\""
                        ])
                        (lib.attrNames (hosts // devices));
                  };
                forward-zone = [
                    {
                        name = ".";
                        forward-tls-upstream = "yes";
                        forward-addr = [
                            "1.1.1.1@853#cloudflare-dns.com"
                            "1.0.0.1@853#cloudflare-dns.com"
                        ];
                    }
                ];
            };
        };



      #  services.stubby = {
    #        enable = true;
    #        settings = {
                # ::1 cause error, use 0::1 instead
     #           listen_addresses = [ "127.0.0.1@5300" "0::1@5300" ];
    #            resolution_type = "GETDNS_RESOLUTION_STUB";
    #            dns_transport_list = [ "GETDNS_TRANSPORT_TLS" ];
    #            tls_authentication = "GETDNS_AUTHENTICATION_REQUIRED";
    #            tls_query_padding_blocksize = 128;
     #           idle_timeout = 10000;
     #           round_robin_upstreams = 1;
     #           tls_min_version = "GETDNS_TLS1_3";
      #          dnssec = "GETDNS_EXTENSION_TRUE";
      #          upstream_recursive_servers = [
     #               { address_data = "1.0.0.2"; tls_auth_name = "cloudflare-dns.com"; }
     #               { address_data = "9.9.9.9"; tls_auth_name = "dns.quad9.net"; }
     #           ];
     #       };
    #    };

        services.adguardhome = {
            enable = true;
            host = "127.0.0.1";
            port = 3005;
            mutableSettings = true;
            openFirewall = true;
            settings = {
                http = {
                    address = "127.0.0.1:3005";
                };
                dns = {
                    bind_host = "0.0.0.0";
                    bind_port = 53;
                    upstream_dns = [ "127.0.0.1:5335" ];
                    bootstrap_dns = [ "127.0.0.1:5335" ];
                };
                filtering = {
                    protection_enabled = true;
                    filtering_enabled = true;

                    parental_enabled = false;
                    safe_search.enabled = false;
                };
                filters = map(url: { enabled = true; url = url; }) [
                    "https://adguardteam.github.io/HostlistsRegistry/assets/filter_9.txt"
                    "https://adguardteam.github.io/HostlistsRegistry/assets/filter_11.txt"
                    "https://raw.githubusercontent.com/lassekongo83/Frellwits-filter-lists/master/Frellwits-Swedish-Hosts-File.txt"
                    "https://raw.githubusercontent.com/QuackHack-McBlindy/dotfiles/refs/heads/main/home/.blocklist.txt"
                    "https://easylist.to/easylist/easylist.txt"  # Base filter
                    "https://easylist.to/easylist/easyprivacy.txt"  # Privacy protection                      "https://raw.githubusercontent.com/Spam404/lists/master/main-blacklist.txt"  # Scam protection                                                                                      "https://raw.githubusercontent.com/hoshsadiq/adblock-nocoin-list/master/nocoin.txt"  # Cryptominers
                    "https://osint.digitalside.it/Threat-Intel/lists/latestdomains.txt"  # Malware domains
                ];
            };
        };

        networking.firewall.allowedUDPPorts = [ 53 5335 ];
        networking.firewall.allowedTCPPorts = [ 53 5335 ];
        systemd.services.unbound.stopIfChanged = false;

        systemd.services.adguardhome.serviceConfig = {
            After = [ "network.target" "unbound.service" ];
            Requires = [ "unbound.service" ];
        };

    };}
```
