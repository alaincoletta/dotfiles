# dotfiles

Shell + editor setup shared across my Macs (MacBook Pro, Mac Studio). Private.

| Repo path | Linked to | Notes |
|---|---|---|
| `zsh/.zshrc` | `~/.zshrc` | oh-my-zsh, aliases (`cl`, `ls`, `python`, `bf*`, `~Z`), fzf/mise/direnv/nvm (guarded) |
| `zsh/.zprofile` | `~/.zprofile` | login-shell PATH + secrets |
| `zsh/.zshenv` | `~/.zshenv` | PATH + secrets for non-interactive shells (ssh cmd, mosh/Remux) |
| `vim/.vimrc` | `~/.vimrc` | vim-plug plugins (sneak, surround, easymotion, nerdtree, fzf, tmux-navigator…) |
| `vim/autoload/plug.vim` | `~/.vim/autoload/plug.vim` | vim-plug itself |
| `nvim/init.vim` | `~/.config/nvim/init.vim` | Neovim reuses the Vim config |
| `ghostty/config` | `~/.config/ghostty/config` | Option-as-Alt |
| `terminfo/xterm-ghostty.ti` | `~/.terminfo` | so `ssh` from Ghostty works on hosts without Ghostty |
| `bin/code-sync` | `~/.local/bin/code-sync` | keeps `~/Code` repos cloned/updated on every machine from `code-repos.txt` (`code-sync --scan` here, `code-sync` elsewhere) |
| `bin/pi-link-workers` | `~/.local/bin/pi-link-workers` | start/stop pi-link worker terminals (tmux windows) used as subagents by the addyosmani skills |
| `Brewfile` | — | tools: fzf ripgrep fd bat jq direnv mise neovim tmux gh |

Secrets live in `~/.config/secrets/pi-env.zsh` (chmod 600, **not** in git; copy with scp).
tmux config is in the separate `tmux-config` repo; pi skills/extensions in `pi-skills` / `pi-extensions`.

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
