#!/bin/dash

# Load zenburn colors
. ~/.config/dwmblocks/bar_themes/zenburn

# Network traffic wrapper for zenburn theme
nettraf_output=$(/home/abturet/bin/sb-nettraf 2>/dev/null)

if [ -n "$nettraf_output" ]; then
    printf "^c$yellow^%s^d^" "$nettraf_output"
else
    printf "^c$red^Network unavailable^d^"
fi
