#!/usr/bin/env bash
# Post-install setup for a fresh Omarchy machine.
#   ./setup.sh --profile kid|student|client|full [--with a,b] [--without a,b] [--dry-run]
set -euo pipefail
KIT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
# shellcheck source=lib/common.sh
. "$KIT/lib/common.sh"

usage() { sed -n '2,3p' "$KIT/setup.sh" | cut -c3-; echo "Profiles: $(cd "$KIT/profiles" && ls ./*.conf | sed 's|./||;s|\.conf||' | tr '\n' ' ')"; exit "${1:-0}"; }
profile=''; with=''; without=''; DRY=0
while [ $# -gt 0 ]; do
  case $1 in
    --profile) profile=${2:-}; shift 2 ;;
    --with) with=${2:-}; shift 2 ;;
    --without) without=${2:-}; shift 2 ;;
    --dry-run) DRY=1; shift ;;
    -h|--help) usage ;;
    *) echo "Unknown option: $1" >&2; usage 2 ;;
  esac
done
[ -n "$profile" ] && [ -f "$KIT/profiles/$profile.conf" ] || usage 2
[ "$(id -u)" -ne 0 ] || { echo "Run as the normal user, not root." >&2; exit 1; }

# shellcheck disable=SC1090
. "$KIT/profiles/$profile.conf"   # sets MODULES and PACKAGE_SETS
for m in ${with//,/ }; do MODULES="$MODULES $m"; done
for m in ${without//,/ }; do MODULES=" $MODULES "; MODULES=${MODULES// $m / }; done

failed=()
for m in $MODULES; do
  [ -f "$KIT/modules/$m.sh" ] || { echo "No such module: $m" >&2; exit 2; }
done
for m in $MODULES; do
  say "== $m"
  # shellcheck disable=SC1090
  if ! ( . "$KIT/modules/$m.sh" ); then failed+=("$m"); fi
done
[ ${#failed[@]} -eq 0 ] || { echo "Finished with problems in: ${failed[*]}" >&2; exit 1; }
say "Done ($profile). See docs/AFTER-SETUP.md."
