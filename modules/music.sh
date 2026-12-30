# MIDI keyboard music: Chrome Music Lab + Song Maker web apps, Neothesia (falling-notes
# piano practice; official release, checksum-pinned, since the AUR build fails to compile)
# and its settings (built-in synth + FluidR3 GM sounds). lmms + soundfont-fluid: packages/music.txt.
# A bigger grand piano exists (AUR freepats-salamander-sf2, 1.27 GB); skip it with 8 GB RAM or less.
put "$KIT/bin/music-kit" "$HOME/.local/bin/music-kit" 755
if [ "$DRY" = 1 ]; then say "  would run: music-kit"; else MUSIC_KIT_ICONS="$KIT/files/icons" "$HOME/.local/bin/music-kit"; fi
