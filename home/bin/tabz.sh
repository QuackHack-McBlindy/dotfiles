#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <number>"
    exit 1
fi

num_spaces=$1

if ! command -v wl-paste >/dev/null 2>&1 || ! command -v wl-copy >/dev/null 2>&1; then
    echo "wl-clipboard not installed!"
    exit 1
fi

if [ "$num_spaces" -ge 0 ]; then
    prefix=$(printf '%*s' "$num_spaces")
    wl-paste --no-newline | sed "s/^/$prefix/" | tee /dev/stderr | wl-copy
    operation="increased"
else
    spaces_to_remove=$((num_spaces * -1))
    wl-paste --no-newline | sed "s/^ \{0,$spaces_to_remove\}//" | tee /dev/stderr | wl-copy
    operation="decreased"
fi

echo "-------"
echo "syntax $operation ${num_spaces#-} spaces"
echo "-------"
echo "✓ Copied!"
