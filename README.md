# dotfiles

Shell + editor setup shared across my Macs (MacBook Pro, Mac Studio, MacBook M5). Private.

Key shortcuts I use most (Ghostty, tmux, zsh, yazi, workmux): [SHORTCUTS.md](SHORTCUTS.md).

| Repo path | Linked to | Notes |
|---|---|---|
| `zsh/.zshrc` | `~/.zshrc` | oh-my-zsh, aliases (`cl`, `ls`, `python`, `bf*`, `~Z`), fzf/mise/direnv/nvm (guarded) |
| `zsh/.zprofile` | `~/.zprofile` | login-shell PATH + secrets |
| `zsh/.zshenv` | `~/.zshenv` | PATH + secrets for non-interactive shells (ssh cmd, mosh/Remux) |
| `vim/.vimrc` | `~/.vimrc` | vim-plug plugins (sneak, surround, easymotion, nerdtree, fzf, tmux-navigator, lightline…); gruvbox unless `~/.vimrc.local` sets `g:theme` |
| `vim/autoload/plug.vim` | `~/.vim/autoload/plug.vim` | vim-plug itself |
| `nvim/init.vim` | `~/.config/nvim/init.vim` | Neovim reuses the Vim config |
| `ghostty/config` | `~/.config/ghostty/config` | Option-as-Alt |
| `terminfo/xterm-ghostty.ti` | `~/.terminfo` | so `ssh` from Ghostty works on hosts without Ghostty |
| `bin/code-sync` | `~/.local/bin/code-sync` | keeps `~/Code` repos cloned/updated on every machine from `code-repos.txt` (`code-sync --scan` here, `code-sync` elsewhere) |
| `bin/pi-link-workers` | `~/.local/bin/pi-link-workers` | start/stop pi-link worker terminals (tmux windows) used as subagents by the addyosmani skills |
| `tmux/tmux.conf` | `~/.config/tmux` (M5 only) | MacBook Pro tmux-config keys/plugins + true colour, big scrollback, sessionx on `prefix w` (needs fzf, bat, zoxide), floax floating terminal on `prefix P` (menu `prefix f`), workmux dashboard on `prefix W`; plugins in `~/.tmux/plugins` |
| `workmux/config.yaml` | `~/.config/workmux/config.yaml` (M5 only) | workmux (`brew install raine/workmux/workmux`): one worktree + tmux window per task, pi + shell |
| `yazi/` | `~/.config/yazi` (M5 only) | yazi file manager, Catppuccin Mocha flavor (`ya pkg install` restores it); `y` shell function in `~/.zshrc` |
| `starship/starship.toml` | `~/.config/starship.toml` (M5 only) | directory on the left, everything else on the right; Catppuccin Mocha |
| `Brewfile` | — | tools: fzf ripgrep fd bat jq direnv mise neovim tmux gh |

Secrets live in `~/.config/secrets/pi-env.zsh` (chmod 600, **not** in git; copy with scp).
tmux config is in the separate `tmux-config` repo (the M5 uses `tmux/` here instead); pi skills/extensions in `pi-skills` / `pi-extensions`.

### Per-machine vim colour scheme
`~/.vimrc.local` (not in git) can set the scheme; the M5 uses Catppuccin (true colour):
```vim
let g:theme = 'catppuccin_mocha'
```

### M5 links (not in install.sh yet)
```sh
ln -sfn ~/dotfiles/tmux ~/.config/tmux
ln -sfn ~/dotfiles/starship/starship.toml ~/.config/starship.toml
mkdir -p ~/.config/workmux && ln -sfn ~/dotfiles/workmux/config.yaml ~/.config/workmux/config.yaml
ln -sfn ~/dotfiles/yazi ~/.config/yazi && ya pkg install    # brew install yazi poppler sevenzip resvg
```

## Setup on a machine
Full step-by-step (incl. which keys go where): [SETUP-NEW-MAC.md](SETUP-NEW-MAC.md)

```sh
git clone git@github.com:alaincoletta/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh
```

## Update
Edit files in `~/dotfiles` (they are symlinked, so editing `~/.zshrc` edits the repo), then
```sh
cd ~/dotfiles && git commit -am "..." && git push      # here
cd ~/dotfiles && git pull && ./install.sh              # on the other machine (install.sh is idempotent)
```

### pi notifications (M5)
`pi-notify/` builds `~/Applications/pi.app`, a tiny notifier with pi's logo as its icon.
The pi extension `~/.pi/agent/extensions/attention-notify.ts` (pi-extensions repo) uses it to alert
when pi waits for you or asks a question in a tmux pane you are not looking at.
```sh
~/dotfiles/pi-notify/build.sh     # then allow "pi" in System Settings → Notifications
```
