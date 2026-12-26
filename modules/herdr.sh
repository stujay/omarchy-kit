put "$KIT/files/herdr/config.toml" "$HOME/.config/herdr/config.toml"
for t in herdr-pane herdr-layout; do put "$KIT/bin/$t" "$HOME/.local/bin/$t" 755; done
# herdr-core (hc): separate runtime behind the Herdr mobile app. Installs beside herdr and
# never touches Herdr TUI sessions. Pinned; skip if already there.
if [ -x "$HOME/.local/bin/herdr-core" ] || command -v herdr-core >/dev/null 2>&1; then say "  herdr-core already there"
else run sh -c 'curl -fsSL https://releases.herdr.dev/core/install.sh | HC_VERSION=0.1.23 sh' \
  || say "  could not install herdr-core (offline? run: curl -fsSL https://releases.herdr.dev/core/install.sh | sh)"; fi
