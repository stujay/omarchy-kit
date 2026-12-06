list=()
for s in $PACKAGE_SETS; do
  while read -r p; do [[ -z $p || $p = \#* ]] || list+=("$p"); done < "$KIT/packages/$s.txt"
done
say "  ${#list[@]} packages: ${list[*]}"
run sudo pacman -S --needed --noconfirm "${list[@]}"
