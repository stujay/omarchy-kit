# omarchy-kit

Get a fresh [Omarchy](https://omarchy.org/) machine ready to use. For family, students and clients.

**Contains no accounts, keys, tokens or personal data.** Keep it that way (see below).

    git clone <this repo> omarchy-kit && cd omarchy-kit
    ./setup.sh --profile kid --dry-run     # look first
    ./setup.sh --profile kid

| Profile | Packages | ArtCraft apps | Vim, Herdr, languages | Agent wiring | Family web filter | Learning games |
|---|---|---|---|---|---|---|
| `kid` | yes | yes | yes | no | yes | yes |
| `student` | yes | yes | yes | yes | no | no |
| `client` | yes | yes | yes (no extra game packs) | yes | no | no |
| `full` | yes | yes | yes | yes | no | yes |

Agents covered: Claude, Codex, Grok, OpenCode, Gemini CLI, Antigravity (agy), Qwen, Pi, with Herdr hooks and the ArtCraft tools. Sign-in and keys: `docs/AGENTS-AND-KEYS.md`.

Add or drop parts: `--with agents`, `--without family-dns`.

Anything replaced is backed up next to it as `*.bak-kit.<time>`.

## Rules for changes
- Nothing personal: no names, emails, hostnames, IP addresses, tokens, SSH or GPG files, session data or client material.
- Run `checks/scan.sh` before committing. Turn on the commit hook once: `git config core.hooksPath .githooks`.
- Put your own private words (names, clients, hosts) in `~/.config/omarchy-kit/denylist.txt`, one per line. That file stays outside the repo.
