{
  pkgs,
  system,
  inputs,
  self
} : let
  myBuildInputs = with pkgs; [
    git
    nixpkgs-fmt
    rustc
    clang
    cargo
    cargo-msrv
    clippy
    pkg-config
    dbus
    pipewire
    libclang
    alsa-lib

    wayland
    libxkbcommon
    libffi
    libGL
    libgbm
  ];

  formatRed = name: "echo - \$'\\e[0;31m'${name}\$'\\e[0m'";
  formatHeader = text: "echo \$'\\e[1m'${text}\$'\\e[0m'";
in {
  buildInputs = myBuildInputs;

  shellHook = ''
    export PKG_CONFIG_PATH="${pkgs.alsa-lib.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"

    export OPENSSL_INCLUDE_DIR=$(nix eval --raw nixpkgs#openssl.dev)/include
    export OPENSSL_LIB_DIR=$(nix eval --raw nixpkgs#openssl.out)/lib
    export LIBCLANG_PATH="${pkgs.libclang.lib}/lib"

    echo "Running on ${system}"
    echo ""
    ${formatHeader "Build inputs:"}
    ${pkgs.lib.concatMapStringsSep "\n" (pkg: "echo - \$'\\e[0;31m'${pkg.name}\$'\\e[0m'") myBuildInputs}
  '';

  CMAKE_POLICY_VERSION_MINIMUM = "3.5";
  NIX_CONFIG = "system = ${system}";
}
