#!/usr/bin/dash

# dwmblocks Theme Switcher
# Usage: ./switch_theme.sh [onedark|zenburn]

if [ $# -eq 0 ]; then
    echo "Usage: $0 [onedark|zenburn]"
    echo "Current theme files:"
    echo "  - config_onedark.h (cool blues and greys)"
    echo "  - config_zenburn.h (warm earth tones)"
    exit 1
fi

theme="$1"
dwmblocks_dir="/home/abturet/Development/git/dwmblocks"

case "$theme" in
    "onedark")
        echo "Switching to onedark theme..."
        cp "$dwmblocks_dir/config_onedark.h" "$dwmblocks_dir/config.h"
        ;;
    "zenburn")
        echo "Switching to zenburn theme..."
        cp "$dwmblocks_dir/config_zenburn.h" "$dwmblocks_dir/config.h"
        ;;
    *)
        echo "Error: Unknown theme '$theme'"
        echo "Available themes: onedark, zenburn"
        exit 1
        ;;
esac

echo "Recompiling dwmblocks..."
cd "$dwmblocks_dir" && make

echo "Restarting dwmblocks..."
killall dwmblocks 2>/dev/null
cd "$dwmblocks_dir" && ./dwmblocks &

echo "Theme switched to $theme!"
echo "Current status bar:"
sleep 1
cd "$dwmblocks_dir" && xgetrootname/xgetrootname
