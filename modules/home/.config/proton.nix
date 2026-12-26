{
  config,
  lib,
  ...
} : {

    file.".config/Proton/VPN/settings.json" = ''
      {
          "protocol": "wireguard",
          "killswitch": 0,
          "custom_dns": {
              "enabled": false,
              "ip_list": []
          },
          "ipv6": true,
          "anonymous_crash_reports": false,
          "features": {
              "netshield": 2,
              "moderate_nat": false,
              "vpn_accelerator": true,
              "port_forwarding": true
          }
      }
    '';


    file.".config/Proton/VPN/app-config.json" = ''
      {
          "tray_pinned_servers": [],
          "connect_at_app_startup": "SE#127",
          "start_app_minimized": false
      }

    '';}
