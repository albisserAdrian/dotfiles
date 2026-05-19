# dotfiles

Personal configs managed with [GNU Stow](https://www.gnu.org/software/stow/manual/stow.html).
Tailored for [Omarchy](https://omarchy.org/) (Arch + Hyprland), but most packages
work on any Linux setup.

## Layout

Each top-level directory is a stow package. Stow treats the package as a
mirror of `$HOME`. Running `stow <pkg>` from this repo creates symlinks
from `$HOME` into the package contents.

```
nvim/.config/nvim/           # Neovim (LazyVim)
tmux/.config/tmux/           # tmux + TPM
ghostty/.config/ghostty/     # Ghostty terminal
hypr/.config/hypr/           # Hyprland (Wayland compositor)
waybar/.config/waybar/       # Status bar
walker/.config/walker/       # App launcher
swayosd/.config/swayosd/     # On-screen display
mako/.config/mako/           # Notifications
zsh/.zshrc                   # Shell
agents/.agents/   # Agents skills (generic location, any agent)
```

## Install on a new system

1. Install stow:
   ```bash
   sudo pacman -S stow      # Arch / Omarchy
   sudo apt install stow    # Debian / Ubuntu
   brew install stow        # macOS
   ```

2. Clone into `~/dotfiles`:
   ```bash
   git clone <repo-url> ~/dotfiles
   cd ~/dotfiles
   ```

3. Back up anything you don't want overwritten, then stow everything:
   ```bash
   stow nvim tmux ghostty hypr waybar walker swayosd mako zsh omarchy-skill
   ```

   Or pick what you want:
   ```bash
   stow nvim tmux zsh        # editor + shell only
   stow hypr waybar walker swayosd mako   # desktop only
   ```

   If stow complains that a target already exists (e.g. `~/.config/nvim`),
   move it aside first:
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   stow nvim
   ```

4. Per-app follow-ups:
   - **tmux**: launch tmux, then press `prefix + I` to let TPM install plugins.
     Default prefix in this config is `C-Space`.
   - **Neovim**: first launch will trigger LazyVim to install plugins from
     `lazy-lock.json`.
   - **Hyprland / waybar / mako / walker / swayosd**: log out and back in,
     or run `omarchy restart waybar` / `hyprctl reload` after stowing.

## Unstow

```bash
stow -D <pkg>     # remove the symlinks for one package
stow -R <pkg>     # restow (useful after adding files)
```

## Notes

- `tmux/.config/tmux/plugins/` is gitignored. TPM owns it on each machine.
- `*.bak` files from `omarchy refresh` are gitignored.

