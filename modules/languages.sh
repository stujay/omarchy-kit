put "$KIT/files/fontconfig/fonts.conf" "$HOME/.config/fontconfig/fonts.conf"
run fc-cache -f
say "  Add keyboards with: fcitx5-configtool"
