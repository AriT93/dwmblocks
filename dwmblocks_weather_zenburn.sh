#!/bin/dash

# Load zenburn colors
. ~/.config/dwmblocks/bar_themes/zenburn

# Weather wrapper for zenburn theme
weather_output=$(/home/abturet/bin/weather.sh 2>/dev/null)

if [ -n "$weather_output" ]; then
    printf "^c$blue^%s^d^" "$weather_output"
else
    printf "^c$red^Weather unavailable^d^"
fi
