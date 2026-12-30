# omarchy-kit

Get a fresh [Omarchy](https://omarchy.org/) machine ready to use. For family, students and clients.

**Contains no accounts, keys, tokens or personal data.** Keep it that way (see below).

    git clone https://github.com/stujay/omarchy-kit.git && cd omarchy-kit
    ./setup.sh --profile kid --dry-run     # look first
    ./setup.sh --profile kid

| Profile | Packages | ArtCraft apps | Vim, Herdr, languages | Agent wiring | Family web filter | Learning games |
|---|---|---|---|---|---|---|
| `kid` | yes | yes | yes | no | yes | yes |
| `student` | yes | yes | yes | yes | no | no |
| `client` | yes | yes | yes (no extra game packs) | yes | no | no |
| `full` | yes | yes | yes | yes | no | yes |

Agents covered: Claude, Codex, Grok, OpenCode, Gemini CLI, Antigravity (agy), Qwen, Pi, with Herdr hooks and the ArtCraft tools. Sign-in and keys: `docs/AGENTS-AND-KEYS.md`.

Herdr module also installs herdr-core (`hc`, for the Herdr phone app). The learning web apps include YouTube Kids and VIM Adventures; `vimtutor` opens Neovim's built-in tutor.

Music module (`kid`, `full`): LMMS, General MIDI sounds, Chrome Music Lab and Song Maker web apps, and Neothesia (falling-notes piano practice for a MIDI keyboard). `music-kit user@host` sets up another machine over SSH.

Bingo module (`kid`, `full`): Bingo Night, a 75-ball bingo caller for game nights with a physical card set (ball globe, master board, winning patterns, spoken calls, winner leaderboard). `files/bingo-night/install.sh user@host` installs it on another machine.

Add or drop parts: `--with agents`, `--without family-dns`.

Anything replaced is backed up next to it as `*.bak-kit.<time>`.

## Status
First public version. Always start with `--dry-run`. The file steps, ArtCraft downloads (checksum-checked) and agent wiring have been tested;
package installs and the family DNS filter need `sudo` and have not been run end to end. Tell the author if something breaks.
It changes your own settings and installs software: read `modules/` first if you want to know exactly what.

## Rules for changes
- Nothing personal: no names, emails, hostnames, IP addresses, tokens, SSH or GPG files, session data or client material.
- Run `checks/scan.sh` before committing. Turn on the commit hook once: `git config core.hooksPath .githooks`.
- Put your own private words (names, clients, hosts) in `~/.config/omarchy-kit/denylist.txt`, one per line. That file stays outside the repo.
