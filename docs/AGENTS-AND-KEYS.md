# Agents and keys

Omarchy installs each coding agent itself the first time you run it, from its own repo, and `omarchy update` keeps it current.
The kit does not install agents (installing them with mise confuses Omarchy and breaks its Claude wrapper). Its `agents` module
connects the ArtCraft tools to every agent that is installed, adds Herdr's status hooks, and prepares a private key file.

## Who signs in how
| Tool | How to sign in |
|---|---|
| Claude, Codex, Grok (subscriptions) | `omarchy agent account add claude` (or `codex`, `grok`): Omarchy keeps these logins in one place |
| OpenCode | `opencode auth login` (pick a provider) |
| Gemini CLI | run `gemini`, sign in with Google |
| Antigravity | run `agy`, sign in |
| Qwen, Pi, others | run the tool and follow its prompt |
| Anything that wants an API key | put it in `~/.config/env/secrets.env`, one `export NAME=...` line per key (names are listed in the file) |

## Rules
- Each person uses their own accounts and keys. Never copy keys between people or machines by hand, and never commit them.
- `~/.config/env/secrets.env` stays private (mode 600). The kit only ever creates it empty, and never reads or overwrites it.
- ArtCraft connection: `artcraft-cli-sync` connects Claude, OpenCode and OpenClaw (when installed), and Gemini, Antigravity and Qwen.
  Codex and Grok are not connected yet. Re-run it after updating ArtCraft apps.
- Age: AI services have minimum ages in their terms. The `kid` profile does not install agents.
