raw=()
for s in $PACKAGE_SETS; do
  while read -r p; do [[ -z $p || $p = \#* ]] || raw+=("$p"); done < "$KIT/packages/$s.txt"
done
# pacman refuses the whole list if one name is unknown, so drop names the repos do not have
list=(); missing=()
if [ "$DRY" = 1 ]; then list=("${raw[@]}"); else
  sudo pacman -Sy >/dev/null 2>&1
  for p in "${raw[@]}"; do if pacman -Si "$p" >/dev/null 2>&1; then list+=("$p"); else missing+=("$p"); fi; done
fi
say "  ${#list[@]} packages: ${list[*]}"
[ ${#missing[@]} -eq 0 ] || say "  not in the repos, skipped: ${missing[*]}"
run sudo pacman -S --needed --noconfirm "${list[@]}"
