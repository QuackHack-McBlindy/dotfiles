# ddotfiles/packages/health-rs.nix ⮞ https://github.com/QuackHack-McBlindy/dotfiles
{ # 🦆 says ⮞ health-rs does JSON system health
  self,
  lib,
  pkgs,
  rustPlatform,
  fetchFromGitHub,
  ...
} : let

in
rustPlatform.buildRustPackage {
  pname = "dasdas";
  version = "0.1.0";

  src = ./hypr_zoomer;

  cargoLock = {
    lockFile = ./hypr_zoomer/Cargo.lock;
  };

  nativeBuildInputs = [

    rustPlatform.bindgenHook
  ];

  buildInputs = [ ];

  meta = with lib; {
    description = "Wrapper for hypr_zoomer";
    license = licenses.mit;
    maintainers = [ "QuackHack-McBlindy" ];
    mainProgram = "zyper-zoomer";

  };}
