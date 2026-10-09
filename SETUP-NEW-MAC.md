# Setting up a new Mac (and connecting it to the Mac Studio)

Which keys go where, in order. Everything the new machine needs comes from four private
GitHub repos (`dotfiles`, `tmux-config`, `pi-skills`, `pi-extensions`) plus one secrets file.

| Key / credential | Where it lives | Who needs it |
|---|---|---|
| Tailscale login | Tailscale app (chacahua@mac.com tailnet) | new Mac → reaches the Studio as `alains-mac-studio` / `100.89.232.77` |
| **New Mac's SSH key** (`~/.ssh/id_ed25519`, generated *on the new Mac*) | public half → Studio `~/.ssh/authorized_keys` **and** → GitHub (Settings → SSH keys) | ssh/mosh to the Studio, cloning the private repos |
| `~/.config/secrets/pi-env.zsh` | copied from an existing Mac (scp), never in git | pi providers (Azure, Moonshot, oMLX, Typesafe…), shell tools |
| `~/.pi/agent/auth.json` | copy from an existing Mac, or re-`/login` in pi | OAuth providers (Cursor, Mistral, Moonshot) |

One rule: **never copy a private key between machines** — generate one per device and authorise its public key.

## 1. Basics (needs your password once)
```sh
xcode-select --install                                   # git, compilers
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install --cask tailscale ghostty                    # Tailscale: open it, sign in, enable MagicDNS
brew install node && npm install -g @earendil-works/pi-coding-agent
```

## 2. SSH key for this Mac → Studio and GitHub
```sh
ssh-keygen -t ed25519 -C "alaincoletta@$(hostname -s)"   # no passphrase needed; keep it on this Mac only
cat ~/.ssh/id_ed25519.pub                                # copy this line
```
- **Studio:** `ssh-copy-id alaincoletta@alains-mac-studio` (password once), or from a Mac that already has access:
  `ssh alains-mac-studio 'echo "<paste pub key>" >> ~/.ssh/authorized_keys'`
- **GitHub:** https://github.com/settings/ssh/new → title = this Mac's name → paste.
  Test both: `ssh alains-mac-studio hostname` and `ssh -T git@github.com`.

## 3. Secrets file (from an existing Mac, e.g. the Studio)
```sh
mkdir -p ~/.config/secrets && chmod 700 ~/.config/secrets
scp alains-mac-studio:~/.config/secrets/pi-env.zsh ~/.config/secrets/ && chmod 600 ~/.config/secrets/pi-env.zsh
```

## 4. Dotfiles (shell, vim, ghostty, tools)
```sh
git clone git@github.com:alaincoletta/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh
exec zsh
```

## 5. tmux (config + reboot-safe sessions)
```sh
git clone git@github.com:alaincoletta/tmux-config.git ~/tmux-config
ln -sf ~/tmux-config/.tmux.conf ~/.tmux.conf
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
TMUX_TMPDIR=/tmp tmux new -d -s _setup && ~/.tmux/plugins/tpm/bin/install_plugins && tmux kill-server
cp ~/tmux-config/scripts/tmux-restore-on-login.sh ~/.local/bin/ && chmod +x ~/.local/bin/tmux-restore-on-login.sh
cp ~/tmux-config/launchd/com.alaincoletta.tmux-restore.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.alaincoletta.tmux-restore.plist
```

## 6. pi (skills, extensions, settings)
```sh
git clone git@github.com:alaincoletta/pi-skills.git     ~/.pi/agent/skills
git clone git@github.com:alaincoletta/pi-extensions.git ~/.pi/agent/extensions
scp alains-mac-studio:~/.local/bin/pi-sync ~/.local/bin/ && chmod +x ~/.local/bin/pi-sync
scp alains-mac-studio:~/.pi/agent/{settings.json,models.json,keybindings.json,AGENTS.md,auth.json} ~/.pi/agent/
pi-sync                                                  # installs the package extensions listed in packages.json
```
- In `models.json`, the oMLX `baseUrl` must be `http://100.89.232.77:8000/v1` on a laptop (the Studio's copy says 127.0.0.1).
- `auth.json` holds OAuth tokens; if a provider complains, `/login` again in pi.

## 7. Connecting to the Studio
| What | Command |
|---|---|
| Shell | `ssh alains-mac-studio` (MagicDNS; or `100.89.232.77`, or `Alains-Mac-Studio.local` on the home LAN) |
| tmux session there | `ssh -t alains-mac-studio 'TMUX_TMPDIR=/tmp tmux attach -t <name>'` |
| mosh (laggy networks) | `brew install mosh` then `mosh alains-mac-studio` |
| oMLX models in pi | `/model` → the `omlx` entries (key comes from `$OMLX_API_KEY`) |
| Documents | `CV`, `CV-melanie` are in iCloud Drive — sign in to iCloud and they appear |

Optional, only if this Mac runs Cisco Secure Client: install the Tailscale route-heal agent
(`~/.local/bin/tailscale-route-heal.sh` + `~/Library/LaunchAgents/com.alaincoletta.tailscale-route-heal.plist`, copy from the MacBook).

## 8. Keep in sync afterwards
```sh
pi-sync                                            # pi skills + extensions (commit, pull, push, install)
cd ~/dotfiles    && git pull && ./install.sh       # shell/vim after changes elsewhere
cd ~/tmux-config && git pull                       # tmux config (symlinked, no reinstall needed)
scp alains-mac-studio:~/.config/secrets/pi-env.zsh ~/.config/secrets/   # when a key changes
```
