cfg=$HOME/.config/nvim
put "$KIT/files/nvim/kit_keymaps.lua" "$cfg/lua/config/kit_keymaps.lua"
line='require("config.kit_keymaps")'
if grep -qsF "$line" "$cfg/lua/config/keymaps.lua"; then say "  keymaps already loaded"
elif [ "$DRY" = 1 ]; then say "  would add $line to keymaps.lua"
else mkdir -p "$cfg/lua/config"; printf '\n%s\n' "$line" >> "$cfg/lua/config/keymaps.lua"; say "  loaded kit keymaps"; fi
put "$KIT/files/nvim/VIM-PRACTICE.md" "$HOME/Documents/VIM-PRACTICE.md"
# vimtutor: Omarchy has no classic vim, so point the usual command at Neovim's :Tutor
if [ "$DRY" = 1 ]; then say "  would add ~/.local/bin/vimtutor"
else mkdir -p "$HOME/.local/bin"; printf '#!/bin/sh\nexec nvim +Tutor "$@"\n' > "$HOME/.local/bin/vimtutor"; chmod 755 "$HOME/.local/bin/vimtutor"; say "  added vimtutor (opens nvim :Tutor)"; fi
