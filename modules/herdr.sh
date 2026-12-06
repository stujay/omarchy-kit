put "$KIT/files/herdr/config.toml" "$HOME/.config/herdr/config.toml"
for t in herdr-pane herdr-layout; do put "$KIT/bin/$t" "$HOME/.local/bin/$t" 755; done
