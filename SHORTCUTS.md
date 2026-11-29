# Terminal and tmux shortcuts

The keys I use most, in Ghostty → tmux → zsh (vi mode). All keys come from the live config.
The full reference (every key, popup keys, yazi, copy mode) is the pi skill `sc-help`:
run `/sc-help` or `/sc-help <topic>` in pi.

**tmux prefix is `Ctrl-a`.** `⌃a x` means: press Ctrl-a, release, then press `x`.
If you forget a key, `⌃a ?` lists every key and `⌃a /` followed by a key explains that key.

## The essential keys

| Key | Does |
|---|---|
| `⌃a w` | **sessionx**: fuzzy switch / create / rename / kill sessions |
| `⌃a W` | **workmux dashboard**: all agents in all sessions |
| `⌃a \|` · `⌃a -` | split side by side · one above the other (same folder) |
| `Ctrl-h/j/k/l` | move between tmux panes **and** vim splits (no prefix) |
| `⌃a z` (or `⌃a m`) | zoom / unzoom the pane |
| `⌃a c` · `⌃a 1…9` | new window · go to window N |
| `⌃a [` | copy mode: `v` select, `y` copy to the macOS clipboard |
| `⌃a P` | floating scratch terminal (floax): show / hide |
| `⌃a d` | detach (`tmux a` to come back) |
| `z <folder>` · `y` | jump to a folder (zoxide) · file manager (yazi) |

## tmux

### Panes
| Key | Does |
|---|---|
| `⌃a \|` · `⌃a -` | split side by side · one above the other |
| `Ctrl-h/j/k/l` | move left / down / up / right (through vim splits too) |
| `⌃a ⌃a` · `⌃a ;` | next pane · last used pane |
| `⌃a h/j/k/l` | resize by 5 cells (hold to repeat) |
| `⌃a z` / `⌃a m` | zoom / unzoom |
| `⌃a {` · `⌃a }` | swap with the previous / next pane |
| `⌃a Space` | cycle layouts |
| `⌃a !` | move the pane to its own window |
| `⌃a x` | close the pane (asks y/n) |

### Windows
| Key | Does |
|---|---|
| `⌃a c` · `⌃a ,` | new window · rename |
| `⌃a 1…9` · `⌃a n` / `⌃a p` | go to window N · next / previous |
| `⌃a <` · `⌃a >` | move the window left / right |
| `⌃a C` | colour menu for the window name |
| `⌃a &` | close the window (asks y/n) |

### Sessions
| Key | Does |
|---|---|
| `⌃a w` | sessionx popup (below) |
| `⌃a e` · `⌃a E` | tree of sessions → windows → panes · list of sessions only |
| `⌃a L` · `⌃a (` / `⌃a )` | last session · previous / next session |
| `⌃a $` | rename the session |
| `⌃a d` | detach |

In the **sessionx** popup: type and press `Enter` to switch. If no session has that name,
sessionx creates one in the zoxide folder that matches. `Ctrl-y` opens that folder as a new
window instead. `Alt-Backspace` kills, `Ctrl-r` renames, `Ctrl-w` lists windows and `Esc` closes.

### Floating panes
| Key | Does |
|---|---|
| `⌃a P` | floax terminal: show / hide (it stays in its own folder) |
| `⌃a f` | floax menu: `+` / `-` size, `f` full screen, `e` embed as a window |
| `⌃a Tab` | new tmux floating pane, bottom centre |
| `⌃a @` | dock a floating pane, or float the current pane |

### Copy and paste
| Key | Does |
|---|---|
| `⌃a [` | copy mode (mouse scroll also starts it); vi keys, `/` search |
| `v` · `V` · `Ctrl-v` | select · select a line · select a rectangle |
| `y` or `Enter` | copy to the macOS clipboard |
| `⌃a s` · `⌃a S` | easymotion jump: 1 char · 2 chars |
| `⌃a ]` · `⌃a =` | paste the last copy · pick from all copies |

### Admin
| Key | Does |
|---|---|
| `⌃a r` | reload `tmux.conf` |
| `⌃a ⌃s` · `⌃a ⌃r` | save · restore all sessions (resurrect; continuum also saves every 15 min) |
| `⌃a I` · `⌃a U` | TPM: install · update plugins |
| `⌃a b` | status bar: top ↔ bottom |
| `⌃a ⌃l` | clear the screen |

## Shell (zsh, vi mode)

| Key or command | Does |
|---|---|
| `Esc` | normal mode (the prompt shows `[N] >>>`); `i` / `a` / `A` go back to typing |
| `Esc` `/` text `Enter` | search history; `n` gives the next match |
| `↑` / `↓` | previous / next history line |
| `Ctrl-w` · `Ctrl-u` | delete a word · delete to the start of the line |
| `z <part>` · `zi` | jump to a folder you visited before · pick one with fzf |
| `y` | yazi; `q` quits **into** the current folder, `Q` quits and stays |
| `cl` · `ls` | clear · long list, newest last |

## Yazi (most used)

| Key | Does |
|---|---|
| `h` / `l` · `j` / `k` | parent / enter · down / up |
| `Enter` · `O` | open · choose an app (Markdown: nvim, `O` → Typora) |
| `Space` · `y` · `x` · `p` | select · copy · cut · paste |
| `a` · `r` · `d` | create (add `/` for a folder) · rename · to trash |
| `.` | show / hide hidden files |
| `s` · `S` · `z` | find names (fd) · find in contents (ripgrep) · jump (fzf) |
| `cc` | copy the file path |

## Ghostty

- `Option` acts as **Alt**, so the tmux `Alt-…` keys work. Option no longer types accented letters.
- Shift-Enter and Ctrl-Enter reach programs in tmux, e.g. pi.

## Gotchas

- `Ctrl-r` does **not** search history (vi mode). Use `Esc` `/`.
- `Ctrl-a` / `Ctrl-e` do **not** jump to the start / end of the line. Use `Esc` then `0` / `$`.
- `Ctrl-l` moves to the right pane. To clear, use `⌃a ⌃l` or `cl`.
- `⌃a s` is easymotion, not the session list. `⌃a w` is sessionx, not the window list (that is `⌃a e`).
- An agent shows in `⌃a W` only if workmux hooks are installed for it. If it is missing,
  run `workmux setup --hooks` and restart the agent.

## Keep this up to date

After a config change, compare this file with the live keys:

```sh
tmux list-keys -T prefix     # prefix keys, plugins included
tmux list-keys -T root       # keys without the prefix
```

Update this file and the `sc-help` skill (`~/.pi/agent/skills/productivity/sc-help/`) together.
