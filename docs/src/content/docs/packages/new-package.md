---
title: Add a new package
description: How to do packaging within this flake.
---

# **Quick Start**


Create a new directory inside `packages/` name it as your package name.<br>
COpy the source code into the created directory.<br>
Then create a `.nix` file inside the `packages/` as well.<br>


## **Examples:**


**Rust**

```bash
{
  self,
  lib,
  pkgs,
  rustPlatform,
  fetchFromGitHub,
  ...
} : let
in
rustPlatform.buildRustPackage {
  pname = "health-rs";
  version = "0.1.0";

  src = ./health-rs;

  cargoLock = {
    lockFile = ./health-rs/Cargo.lock;
  };

  nativeBuildInputs = [

    rustPlatform.bindgenHook
  ];

  buildInputs = [ ];

  meta = with lib; {
    description = "System health reports";
    license = licenses.mit;
    maintainers = [ "QuackHack-McBlindy" ];
    mainProgram = "health-rs";

  };}
```

<br>


**Python**

```bash
{
  self,
  lib,
  stdenv,
  python3,
} : let
  ducktrace-python = self.inputs.ducktrace-python.packages.${stdenv.system}.default;

  pythonEnv = python3.withPackages (ps: [
    ps.beautifulsoup4
    ducktrace-python
  ]);
in
stdenv.mkDerivation {
  name = "kagi";
  src = ./kagi;

  buildInputs = [
    pythonEnv
  ];

  propagatedBuildInputs = [ pythonEnv ];

  installPhase = ''
    mkdir -p $out/bin
    echo "#!${pythonEnv}/bin/python3" > $out/bin/kagi  # 🦆 says ⮞ Use wrapped python
    cat $src/kagi.py >> $out/bin/kagi
    chmod +x $out/bin/kagi
  '';

  meta = {
    description = "Kagi Search using scraping from the web with session token";

  };}
```

<br>


**Qt (Python)**

```bash
{
  self,
  stdenv,
  lib,
  pkgs,
  python3,
} : let
  pythonEnv = python3.withPackages (ps: [
    ps.requests
    ps.uvicorn
    ps.psutil
    ps.pyside6
    ps.qasync
  ]);
  icon = ./../modules/themes/icons/duckPUCK.png;
in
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

  buildInputs = [
    pythonEnv
    pkgs.qt6.qtbase
    pkgs.qt6.qtwayland
  ];
  propagatedBuildInputs = [ pythonEnv ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    echo "#!${pythonEnv}/bin/python3" > $out/bin/duckPUCK
    cat $src/duckPUCK.py >> $out/bin/duckPUCK
    chmod +x $out/bin/duckPUCK

    runHook postInstall
  '';

  meta = {
    description = ''
      Swedish hockey stats Qt applicationn.
    '';
    license = lib.licenses.mit;
    maintainers = [ "QuackHack-McBlindy" ];

  };}
```

<br>




