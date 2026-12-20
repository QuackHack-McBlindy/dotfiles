#!/usr/bin/env bash

nix-shell -p wev --run 'wev | grep --line-buffered -oP "sym: \K\S+"'
