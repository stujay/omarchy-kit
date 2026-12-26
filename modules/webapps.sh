# Web apps as launcher entries (app menu, own window). Add more lines the same way.
webapp() {  # webapp NAME URL ICON-URL
  if [ -f "$HOME/.local/share/applications/$1.desktop" ]; then say "  already there: $1"; return 0; fi
  run omarchy webapp install "$1" "$2" "$3" || say "  could not add $1 (offline? run: omarchy webapp install \"$1\" \"$2\" \"$3\")"
}
webapp "YouTube Kids" "https://www.youtubekids.com/" "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/youtube.png"
webapp "VIM Adventures" "https://vim-adventures.com/" "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/vim.png"
