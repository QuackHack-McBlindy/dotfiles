---
title: quackhack-mcpkgs
description: Adds flake packages to nixpkgs. 
---


An overlay that automatically turns every .nix file in a packages directory into an attribute on the nixpkgs package set — so you can write pkgs.<name>.<br>

## **How it works**

Given an overlay applied via nixpkgs.extend (or the overlays attribute in a flake), it:<br>

1. Reads ./../packages relative to the overlay file.

2. Keeps only regular files (directories, symlinks to dirs, etc. are ignored).

3. Strips the trailing .nix from each filename to derive the attribute name.

4. Imports each file with final.callPackage, passing self (the flake's own inputs.self) as an argument.

5. Returns the resulting attribute set, which extend merges into prev - so nixpkgs stays intact and your packages are added alongside it.
