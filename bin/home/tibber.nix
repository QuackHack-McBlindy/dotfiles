# dotfiles/bin/home/tibber.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
{ # 🦆 says ⮞ Fetches electricity price data
  self,
  lib,
  config,
  pkgs,
  cmdHelpers,
  zigduck,
  ...
} : let
  # 🦆 says ⮞ dis fetch what host has Mosquitto
  sysHosts = lib.attrNames self.nixosConfigurations;

  zigduckHost = lib.findSingle (host:
      let cfg = self.nixosConfigurations.${host}.config;
      in builtins.elem "zigduck" cfg.this.host.modules.services
    ) null null sysHosts;

  isZigduckHost = config.this.host.hostname == zigduckHost;

in {
  security.sudo.extraRules = [
    {
      users = [ "pungkula" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/systemctl start xmrig";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/systemctl stop xmrig";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  yo.scripts.tibber = {
    description = "Fetches home electricity price data and starts/stops XMRig based on price. ";
    category = "🛖 Home Automation";
    aliases = ["el"];
    runEvery = "05";
    parameters = [
      { name = "mode"; description = "Operational mode, possible values are: price, usage and history"; default = "usage";  }
      { name = "homeIDFile"; description = "File path containing the Tibber user home ID"; default = config.sops.secrets.tibber_id.path;  }
      { name = "APIKeyFile"; description = "File path containing the Tibber API key"; default = config.sops.secrets.tibber_key.path;  }
      { name = "filePath"; description = "File path to store data"; default = "/home/pungkula/tibber_data.txt";  }
      { name = "user"; description = "User which Mosquitto runs on"; default = "mqtt"; optional = false; }
      { name = "pwfile"; description = "Password file for Mosquitto user"; optional = false; default = config.sops.secrets.z2m_mosquitto.path; }
    ];
    logLevel = "INFO";
    helpFooter = ''
      ${pkgs.gnuplot}/bin/gnuplot -persist <<EOF
set xdata time
set timefmt "%Y-%m-%d %H:%M"
set format x "%H:%M"
set title "Tibber Electricity Price (SEK/kWh)"
set xlabel "Time"
set ylabel "Price"
set grid
plot "/home/pungkula/tibber_data.txt" using 1:3 with linespoints title "Price"
EOF
    '';
    code = ''
      ${cmdHelpers}
      TIBBER_TOKEN=$(cat $APIKeyFile)
      HOME_ID=$(cat $homeIDFile)
      SAVE_PATH="$filePath"

      if [[ "$mode" == "price" ]]; then
        QUERY_JSON=$(${pkgs.jq}/bin/jq -n \
          --arg q "{
            viewer {
              home(id: \"$HOME_ID\") {
                currentSubscription {
                 priceInfo {
                    current {
                      total
                      energy
                      tax
                      startsAt
                      currency
                    }
                  }
                }
              }
            }
          }" \
          '{query: $q}')

        RESPONSE=$(curl -s -X POST https://api.tibber.com/v1-beta/gql \
          -H "Authorization: Bearer $TIBBER_TOKEN" \
          -H "Content-Type: application/json" \
          -d "$QUERY_JSON")

        dt_debug "$RESPONSE"

        TOTAL_RAW=$(echo "$RESPONSE" | ${pkgs.jq}/bin/jq -r '.data.viewer.home.currentSubscription.priceInfo.current.total')
        TOTAL=$(printf "%.2f" "$TOTAL_RAW")


        TIMESTAMP=$(date +"%Y-%m-%d %H:%M")
        echo "$TIMESTAMP $TOTAL" >> "$SAVE_PATH"


        dt_debug "$TOTAL SEK / kWh"
        echo "$TOTAL SEK / kWh"
        ${lib.optionalString isZigduckHost ''
          zigduck-cli --publish --topic "${zigduck.baseTopic}/tibber/price" --payload "{\"current_price\": $TOTAL}"
          dt_debug "published price"
        ''}
        yo say --text "Aktuellt elpris är just nu: $TOTAL kronor per kilo watt timme"
      fi

      if [[ "$mode" == "history" ]]; then
        QUERY_JSON=$(${pkgs.jq}/bin/jq -n \
          --arg q "{
            viewer {
              home(id: \"$HOME_ID\") {
                consumption(resolution: MONTHLY, last: 12) {
                  nodes {
                    from
                    to
                    consumption
                  }
                }
              }
            }
          }" \
          '{query: $q}')

        RESPONSE=$(curl -s -X POST https://api.tibber.com/v1-beta/gql \
          -H "Authorization: Bearer $TIBBER_TOKEN" \
          -H "Content-Type: application/json" \
          -d "$QUERY_JSON")

        dt_debug "$RESPONSE"

        ${pkgs.jq}/bin/jq -r '.data.viewer.home.consumption.nodes[] |
          "\(.from) \(.consumption)"' <<< "$RESPONSE" | while read -r date kwh; do
            month=$(date -d "$date" +%B) # Converts ISO date to full month name
            printf "%-9s: %s kWh\n" "$month" "$kwh"
        done
      fi


      if [[ "$mode" == "usage" ]]; then
        QUERY_JSON=$(${pkgs.jq}/bin/jq -n \
          --arg q "{
            viewer {
              home(id: \"$HOME_ID\") {
                consumption(resolution: DAILY, last: 60) {
                  nodes {
                    from
                    consumption
                  }
                }
              }
            }
          }" \
          '{query: $q}')

        RESPONSE=$(curl -s -X POST https://api.tibber.com/v1-beta/gql \
          -H "Authorization: Bearer $TIBBER_TOKEN" \
          -H "Content-Type: application/json" \
          -d "$QUERY_JSON")

        dt_debug "$RESPONSE"

        CURRENT_MONTH=$(date +%Y-%m)
        TOTAL_KWH=$(${pkgs.jq}/bin/jq -r '.data.viewer.home.consumption.nodes[] |
          select(.from | startswith("'"$CURRENT_MONTH"'")) |
          .consumption' <<< "$RESPONSE" | awk '{sum+=$1} END{print sum}')

        MONTH_NAME=$(LC_TIME=sv_SE.UTF-8 date +%B)

        dt_debug "Elförbrukning hittills i $MONTH_NAME: $TOTAL_KWH kWh"
        echo "$TOTAL_KWH"

        ${lib.optionalString isZigduckHost ''
          zigduck-cli --publish --topic "${zigduck.baseTopic}/tibber/usage" --payload "{\"monthly_usage\": \"$TOTAL_KWH\"}"
          dt_debug "published usage"
        ''}


        QUERY_JSON=$(${pkgs.jq}/bin/jq -n \
          --arg q "{
            viewer {
              home(id: \"$HOME_ID\") {
                currentSubscription {
                 priceInfo {
                    current {
                      total
                      energy
                      tax
                      startsAt
                      currency
                    }
                  }
                }
              }
            }
          }" \
          '{query: $q}')

        RESPONSE=$(curl -s -X POST https://api.tibber.com/v1-beta/gql \
          -H "Authorization: Bearer $TIBBER_TOKEN" \
          -H "Content-Type: application/json" \
          -d "$QUERY_JSON")

        dt_debug "$RESPONSE"

        TOTAL_RAW=$(echo "$RESPONSE" | ${pkgs.jq}/bin/jq -r '.data.viewer.home.currentSubscription.priceInfo.current.total')
        TOTAL=$(printf "%.2f" "$TOTAL_RAW")


        TIMESTAMP=$(date +"%Y-%m-%d %H:%M")
        echo "$TIMESTAMP $TOTAL" >> "$SAVE_PATH"


        dt_debug "$TOTAL SEK / kWh"
        echo "$TOTAL SEK / kWh"
        ${lib.optionalString isZigduckHost ''
          zigduck-cli --publish --topic "${zigduck.baseTopic}/tibber/price" --payload "{\"current_price\": \"$TOTAL\"}"
          zigduck-cli --publish --topic "${zigduck.baseTopic}/tibber/energy" --payload "{\"current_price\": \"$TOTAL\", \"monthly_usage\": \"$TOTAL_KWH\"}"
          dt_debug "published"
        ''}


        yo say --text "Aktuellt elpris är just nu: $TOTAL kronor per kilo watt timme"
      fi

      if (( $(echo "$TOTAL > 0.52" | bc -l) )); then
        dt_debug "Price is $TOTAL: stopping xmrig"
        sudo systemctl stop xmrig
      else
        dt_debug "Price is $TOTAL: starting xmrig"
        sudo systemctl start xmrig
      fi
    '';
    voice = {
      priority = 3;
      sentences = [
        "(va|vad) kostar (strömmen|elen)"
        "hur mycket kostar (strömmen|elen)"
        "vad är el[ ]priset [just] [nu]"
      ];
    };
  };

  sops.secrets = {
    tibber_id = {
      sopsFile = ./../../secrets/tibber-id.yaml;
      owner = config.this.user.me.name;
      group = config.this.user.me.name;
      mode = "0440"; # 🦆 says ⮞ Read-only for owner and group
    };
    tibber_key = {
      sopsFile = ./../../secrets/tibber-key.yaml;
      owner = config.this.user.me.name;
      group = config.this.user.me.name;
      mode = "0440"; # 🦆 says ⮞ Read-only for owner and group
    };

  };}
