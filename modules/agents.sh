# Installs the agent tools, wires them up and prepares a private key file. No accounts, keys or logins are included:
# each person signs in with their own (see docs/AGENTS-AND-KEYS.md).
# Agents come from Omarchy itself: each is a package in its repo, installed the first time you run it
# (claude, codex, opencode, grok, agy, qwen ...) and kept current by `omarchy update`.
# Do NOT install them with mise here: anything already on PATH counts as "installed",
# which blocks Omarchy's own install and breaks its account wrapper (the Claude command loops).
for a in claude opencode; do
  omarchy install ai cli --check "$a" >/dev/null 2>&1 && say "  have $a (Omarchy)" || say "  $a installs itself the first time you run it"
done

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
