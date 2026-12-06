# Shared helpers. KIT and DRY are set by setup.sh.
say() { printf '%s\n' "$*"; }
run() { if [ "$DRY" = 1 ]; then say "  would run: $*"; else "$@"; fi; }
# put SRC DEST [mode]: copy a file, keeping a backup of anything it replaces
put() {
  local src=$1 dest=$2 mode=${3:-644}
  if [ -f "$dest" ] && cmp -s "$src" "$dest"; then say "  unchanged: $dest"; return 0; fi
  if [ "$DRY" = 1 ]; then say "  would write: $dest"; return 0; fi
  mkdir -p "$(dirname "$dest")"
  [ -e "$dest" ] && cp -a "$dest" "$dest.bak-kit.$(date +%Y%m%d%H%M%S)"
  install -m "$mode" "$src" "$dest"; say "  wrote: $dest"
}
