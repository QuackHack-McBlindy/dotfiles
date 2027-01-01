{
  lib,
  ...
} : final: prev: {
  buildGo125Module = prev.buildGoModule.override {
    go = prev.go_1_26;

  };}
