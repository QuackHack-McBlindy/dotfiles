# dotfiles/packages/ducckPUCK.nix ⮞ https://github.com/QuackHack-McBlindy/dotfiles
{
  self,
  stdenv,
  lib,
  pkgs,
  python3,
} : let # 🦆 says ⮞ python dependencies
  pythonEnv = python3.withPackages (ps: [
    ps.requests
    ps.uvicorn
    ps.psutil
    ps.pyside6
    ps.qasync
  ]);
  icon = ./../modules/themes/icons/duckPUCK.png;
in # 🦆 says ⮞ source code
stdenv.mkDerivation {
    name = "duckPUCK";
    src = ./duckPUCK;


  nativeBuildInputs = [
    pkgs.qt6.wrapQtAppsHook
    pkgs.copyDesktopItems
  ];

  dependencies = with pkgs.python3.pkgs; [
    pyside6
    qasync
  ];


  desktopItems = [
    (pkgs.makeDesktopItem {
      name           = "duckPUCK";
      desktopName    = "duckPUCK";
      comment        = "duckpuck";
      icon           = "duckPUCK";
      exec           = "duckPUCK";
      startupWMClass = "com.quackhack-mcblindy.duckPUCK";
      terminal       = false;
      categories     = [ "Utility" ];
    })
  ];

  postInstall = ''
    install -Dm644 ${icon} "$out/share/icons/hicolor/256x256/apps/duckPUCK.png"
  '';



  # 🦆 says ⮞ python dependencies
  buildInputs = [
    pythonEnv
    pkgs.qt6.qtbase
    pkgs.qt6.qtwayland
  ];
  propagatedBuildInputs = [ pythonEnv ];

  # 🦆 says ⮞ installer
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    echo "#!${pythonEnv}/bin/python3" > $out/bin/duckPUCK
    cat $src/duckPUCK.py >> $out/bin/duckPUCK
    chmod +x $out/bin/duckPUCK

    runHook postInstall
  '';

  # 🦆 says ⮞ metadata
  meta = {
    description = ''
      Swedish hockey stats Qt applicationn.
    '';
    license = lib.licenses.mit;
    maintainers = [ "QuackHack-McBlindy" ];

  };}
