# dotfiles/bin/default.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 duck say ⮞ dis file just sets simple helpers, loads loggers and auto imports all scripts
    self,
    config,
    lib,
    pkgs,
    ...
} : let # 🦆 duck say ⮞ grabbin' some of dat sweet sweet nix option for fancy fancy configz
  inherit (lib) types mkOption mkEnableOption mkMerge;
  # 🦆 duck say ⮞ recursive nix importer - let'z waddle throu' them dirz through the reeds
  importModulesRecursive = dir:
    let
      entries = builtins.readDir dir;# 🦆 duck say ⮞ read all files & subfolders in dir i say no duck left behind
      modules = lib.attrsets.mapAttrsToList (name: type: # 🦆 duck say ⮞ map over entries, check if directory or nix file
        let path = dir + "/${name}"; # 🦆 duck say ⮞ build path quackfully
        in if type == "directory" then
          importModulesRecursive path # 🦆 duck say ⮞ dive down the directory pond recursively
        else if lib.hasSuffix ".nix" name then
          [ path ] # 🦆 duck say ⮞ found nix file! add it to da list, quack yees
        else
          [] # 🦆 duck say ⮞ no nix file? no worries move along little ducky
      ) entries;
    in lib.flatten modules; # 🦆 duck say ⮞ flatten list of lists go single list - no nested duck nestz here

   importModulesDir = dir:
    let
      entries = builtins.readDir dir; # 🦆 read all files & subfolders in dir
    in lib.flatten (lib.attrsets.mapAttrsToList (name: type:
      let path = dir + "/${name}";
      in if type != "directory" && lib.hasSuffix ".nix" name then
        [ path ]   # 🦆 duck say ⮞ top-level nix file, waddle it in
      else
        []         # 🦆 duck say ⮞ subdir or non-nix file, skip it (no diving this time)
    ) entries);

  # 🦆 duck say ⮞ list all hostz - all ducks in the pond
  sysHosts = lib.attrNames self.nixosConfigurations;
  # 🦆 duck say ⮞ list all devShells - ducklingz ready to hatch dem dev env
  sysDevShells = lib.attrNames self.devShells;

  # 🦆 says ⮞ shortcutz
  zigduck = {
    inherit (config.services.zigduck) stateDir;
    inherit (config.house.zigbee.mosquitto) baseTopic;
  };
  devices = config.house.devices;

  # 🦆 duck say ⮞ stash house for massive amounts of helper functions for yo scripts
  cmdHelpers = import ./helpers.nix {
    inherit config lib pkgs self sysHosts sysDevShells;
    inherit zigduck devices;
  };

  # 🦆BEtracin'⮞RUST'logggin'DUCK'pleasin'
  RustDuckTrace = import ./DuckTrace/rust.nix {
    inherit config lib pkgs self sysHosts sysDevShells;
  }; # 🦆 duck say ⮞ we be duckTracin' even when on da zzznake
  PythonDuckTrace = import ./DuckTrace/python.nix {
    inherit config lib pkgs self sysHosts sysDevShells;
  };

  # 🦆 says ⮞ dis fetch what host has Mosquitto
  mqttHost = lib.findSingle (host:
      let cfg = self.nixosConfigurations.${host}.config;
      in cfg.services.mosquitto.enable or false
    ) null null sysHosts;
  mqttHostip = if mqttHost != null
    then self.nixosConfigurations.${mqttHost}.config.this.host.ip or (
      let
        resolved = builtins.readFile (pkgs.runCommand "resolve-host" {} ''
          ${pkgs.dnsutils}/bin/host -t A ${mqttHost} > $out
        '');
      in
        lib.lists.head (lib.strings.splitString " " (lib.lists.elemAt (lib.strings.splitString "\n" resolved) 0))
    )
    else (throw "No Mosquitto host found in configuration");
  mqttAuth = "-u ${config.house.zigbee.mosquitto.username} -P $(cat ${config.house.zigbee.mosquitto.passwordFile})";
  mqttBroker =
    if mqttHostip == config.this.host.ip
    then "localhost"
    else mqttHostip;

  # 🦆 says ⮞ one swe per script - dis lil' duck knowz ITS OWN name,
  sweFor = scriptName:
    import ./lib.nix { inherit config lib pkgs; inherit scriptName; };
  # 🦆 says ⮞ da generic swe - no name, no voice.lists lookup, just house helpers
  swe = import ./lib.nix { inherit config lib pkgs; };
in { # 🦆 says ⮞ waddle every script file in, one ducky at a time, handin' it a swe
  # 🦆 ⮞ that already knowz which voice.lists belong to it (filename == script name)
  imports = builtins.map (file:
    let scriptName = lib.removeSuffix ".nix" (baseNameOf (toString file));
        # 🦆 says ⮞ hand dis ducky its own swe, preloaded wit' da right script name
        swe' = sweFor scriptName;
    in import file {
      inherit self config lib cmdHelpers PythonDuckTrace RustDuckTrace
              pkgs sysHosts mqttHostip zigduck devices;
      # 🦆 says ⮞ swe' shadows da generic swe in da script - script getz da personal one
      swe = swe';
    } # 🦆 duck say ⮞ import everythang in defined directories
  ) (importModulesRecursive ./system  ++ # 🦆 duck say ⮞ ++
      importModulesDir ./home         ++ # 🦆 duck say ⮞ ++
      importModulesDir ./security     ++ # 🦆 duck say ⮞ ++
      importModulesDir ./maintenance  ++ # 🦆 duck say ⮞ +++++ plus plus plus rots of duck's give lot'z of luck
      importModulesDir ./phone        ++
      importModulesDir ./productivity ++
      importModulesDir ./network      ++
      importModulesDir ./media        ++
      importModulesDir ./files        ++
      importModulesDir ./misc # 🦆 duck say ⮞ enuff enuff dis iz last you have ducks word on dat
  );} # 🦆 duck say ⮞ bye!
