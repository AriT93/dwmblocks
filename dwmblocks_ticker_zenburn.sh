#!/bin/dash

# Load zenburn colors
. ~/.config/dwmblocks/bar_themes/zenburn

# Stock ticker for dwmblocks with zenburn theme
# This is a wrapper around the original sb-ticker to make it zenburn-compatible

# Get the original output and convert color codes
original_output=$(/home/abturet/bin/sb-ticker 2>/dev/null)

# Check if we got output
if [ -z "$original_output" ]; then
    printf "^c$red^📈 Market data unavailable^d^"
    exit 0
fi

# Get the ticker symbol from the config file
ticker_symbol=$(cat ~/.config/tickers 2>/dev/null | head -1)

# Extract just the price from the original output
price=$(echo "$original_output" | sed 's/.*: \(\$[0-9,]*\.[0-9]*\).*/\1/')

# Format with zenburn colors and ticker symbol
printf "^c$green^%s: %s^d^" "$ticker_symbol" "$price"
