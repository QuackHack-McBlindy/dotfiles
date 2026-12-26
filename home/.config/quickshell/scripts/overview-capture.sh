#!/bin/bash
OUT="/tmp/hypr-overview"
mkdir -p "$OUT"
rm -f "$OUT"/*.png

hyprctl clients -j | jq -r '.[] | "\(.address) \(.stableId)"' |
while read -r addr stable; do
    grim -T "$stable" "$OUT/$addr.png" 2>/dev/null
done
