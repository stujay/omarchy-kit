# Official releases from github.com/storytold, checked against their SHA256SUMS.
dir=$HOME/Applications/artcraft
arch=$(uname -m)
bad=0
apps=${ARTCRAFT_ONLY:-$(grep -v '^#' "$KIT/packages/artcraft-apps.txt")}
[ "$profile" = kid ] && apps=$(grep -vx craft-anything <<<"$apps")   # a reverse-engineering tool
for app in $apps; do
  if [ -x "$dir/$app.AppImage" ]; then say "  have $app"; continue; fi
  if [ "$DRY" = 1 ]; then say "  would download $app"; continue; fi
  if ! (
    set -e
    tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
    rel=$(curl -fsSL "https://api.github.com/repos/storytold/$app/releases/latest")
    name=$(jq -r --arg a "-linux-$arch.AppImage" '.assets[].name | select(endswith($a))' <<<"$rel" | head -1)
    [ -n "$name" ]
    for f in "$name" SHA256SUMS.txt; do
      curl -fsSL -o "$tmp/$f" "$(jq -r --arg n "$f" '.assets[] | select(.name == $n) | .browser_download_url' <<<"$rel")"
    done
    cd "$tmp"
    awk -v n="$name" '$2 == n || $2 == "*" n' SHA256SUMS.txt > one.sha
    [ -s one.sha ] && sha256sum -c one.sha >/dev/null
    mkdir -p "$dir" "$HOME/.local/share/applications"
    install -m 755 "$name" "$dir/$app.AppImage"
    printf '[Desktop Entry]\nType=Application\nName=%s\nExec="%s"\nCategories=Graphics;\n' "$app" "$dir/$app.AppImage" \
      > "$HOME/.local/share/applications/artcraft-$app.desktop"
  ); then say "  FAILED: $app"; bad=1; else say "  installed $app"; fi
done
put "$KIT/bin/artcraft-cli-sync" "$HOME/.local/bin/artcraft-cli-sync" 755
[ $bad = 0 ]
