#!/usr/bin/env bash

XDG_CURRENT_DESKTOP=gnome nix-shell -p gnome-control-center --run 'gnome-control-center'
