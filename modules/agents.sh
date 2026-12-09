# Installs the agent tools, wires them up and prepares a private key file. No accounts, keys or logins are included:
# each person signs in with their own (see docs/AGENTS-AND-KEYS.md).
mise_have() { mise ls --installed 2>/dev/null | grep -q "^$1[[:space:]]"; }
for t in claude codex grok antigravity-cli opencode pi qwen; do
  if mise_have "$t"; then say "  have $t"; run mise use -g "$t@latest" >/dev/null 2>&1; continue; fi
  run mise install "$t@latest" || say "  could not install $t"
  # mise shims need a version set, or the command fails (Omarchy's Claude wrapper loops without it)
  run mise use -g "$t@latest" >/dev/null 2>&1 || say "  could not activate $t"
done
command -v gemini >/dev/null && say "  have gemini" || run mise use -g "npm:@google/gemini-cli@latest" || say "  could not install gemini"

# Private key file (created only if missing; never read or overwritten), loaded by new shells
keys=$HOME/.config/env/secrets.env
if [ -e "$keys" ]; then say "  key file exists: left alone"
elif [ "$DRY" = 1 ]; then say "  would create $keys (names only, mode 600)"
else mkdir -p "$(dirname "$keys")"; install -m 600 "$KIT/files/secrets.env.template" "$keys"; say "  created $keys"; fi
line='[ -f "$HOME/.config/env/secrets.env" ] && . "$HOME/.config/env/secrets.env"'
if grep -qsF 'config/env/secrets.env' "$HOME/.bashrc"; then say "  .bashrc already loads the key file"
elif [ "$DRY" = 1 ]; then say "  would add the key-file line to .bashrc"
else printf '\n# API keys (private)\n%s\n' "$line" >> "$HOME/.bashrc"; say "  .bashrc now loads the key file"; fi

# ArtCraft headless tools (MCP) into every agent that is installed
if compgen -G "$HOME/Applications/artcraft/*.AppImage" >/dev/null; then run "$KIT/bin/artcraft-cli-sync"
else say "  no ArtCraft apps yet: run the artcraft module first"; fi

# Herdr status hooks (agy is Herdr's "antigravity-cli")
if command -v herdr >/dev/null; then
  for pair in claude:claude codex:codex opencode:opencode pi:pi grok:grok qwen:qwen agy:antigravity-cli; do
    cmd=${pair%%:*}; integ=${pair##*:}
    command -v "$cmd" >/dev/null && { run herdr integration install "$integ" >/dev/null || say "  could not add the $integ hook"; }
  done
fi
true
