# dotfiles/packages/hypr_magnifier.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 says ⮞ zoom on hyprland
  self,
  lib,
  pkgs,
  rustPlatform,
  fetchFromGitHub,
  ...
} : let

in
rustPlatform.buildRustPackage {
  pname = "hypr-magnifier";
  version = "0.1.0";

  src = ./hypr_magnifier;

  cargoLock = {
    lockFile = ./hypr_magnifier/Cargo.lock;
  };

  nativeBuildInputs = [
    pkgs.pkg-config
    rustPlatform.bindgenHook
  ];

  buildInputs = with pkgs; [
    wayland
    wayland-protocols
    libxkbcommon
    libffi

    libdrm
    libgbm
    libGL
  ];

  meta = with lib; {
    description = "Wrapper for magnifying the display";
    license = licenses.mit;
    maintainers = [ "QuackHack-McBlindy" ];
    mainProgram = "hypr_magnifier";

  };}
