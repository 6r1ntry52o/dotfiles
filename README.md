# dotfiles

Personal dotfiles for WezTerm and Neovim configuration management using GNU Stow.

## Quick Start

### First Time Setup

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

The `install.sh` script will:
1. Check for Homebrew (install if needed)
2. Install GNU Stow (if not already installed)
3. Create symbolic links for all configurations

### Existing Setup

If you already have `~/dotfiles` cloned:

```bash
cd ~/dotfiles
stow wezterm
stow nvim
```

## Directory Structure

```
dotfiles/
├── wezterm/
│   └── .config/wezterm/
│       ├── wezterm.lua       # Main WezTerm configuration
│       └── keybinds.lua      # Key bindings (Ctrl+Q leader key)
├── nvim/
│   └── .config/nvim/         # Neovim configuration (coming soon)
├── install.sh                # Automated setup script
└── README.md                 # This file
```

## How It Works

This repository uses **GNU Stow** to manage dotfiles. Stow creates symbolic links from `~/dotfiles/` to their respective locations in your home directory.

Example:
```
~/dotfiles/wezterm/.config/wezterm/wezterm.lua
    → ~/.config/wezterm/wezterm.lua (symlink)
```

This means:
- Configuration files are stored in git
- Changes in `~/dotfiles/` are immediately reflected in their linked locations
- `git pull` syncs all settings across machines

## Multiple Machines

To sync configuration across machines:

1. **Machine A** (where you made changes):
```bash
cd ~/dotfiles
git add .
git commit -m "Update WezTerm configuration"
git push
```

2. **Machine B** (to get the latest):
```bash
cd ~/dotfiles
git pull
# Changes are automatically applied via symlinks
```

## Adding New Configurations

To add a new tool (e.g., `zsh`):

```bash
mkdir -p ~/dotfiles/zsh/.config/zsh
# Move or create config files
mv ~/.zshrc ~/dotfiles/zsh/
# Create symlink
cd ~/dotfiles && stow zsh
# Commit to git
git add . && git commit -m "Add zsh configuration"
git push
```

## WezTerm Configuration

### Leader Key

- **Leader**: `Ctrl+Q` (timeout: 2000ms)

### Common Keybindings

| Keys | Action |
|------|--------|
| `Leader+W` | Switch workspace |
| `Leader+D` | Split pane vertically |
| `Leader+R` | Split pane horizontally |
| `Leader+H/J/K/L` | Move between panes (Vim-style) |
| `Leader+[` | Enter copy mode (Vim-like) |
| `Cmd+T` | New tab |
| `Cmd+1-9` | Switch to tab N |
| `Ctrl+Shift+R` | Reload configuration |

See `wezterm/.config/wezterm/keybinds.lua` for full bindings.

## Troubleshooting

### Symlinks not working

Verify symlinks are created:
```bash
ls -la ~/.config/wezterm/
# Should show: wezterm -> ../dotfiles/wezterm/.config/wezterm
```

### Stow conflicts

If files already exist and stow refuses to link:
```bash
# Backup existing files
mv ~/.config/wezterm ~/.config/wezterm.backup
# Run stow again
cd ~/dotfiles && stow wezterm
```

### Configuration not reloading

Some applications cache config:
- **WezTerm**: Press `Ctrl+Shift+R` to reload
- Or restart the application

## Platform Support

- macOS (primary target)
- Linux (may require adjustments)
- Windows (not tested)

## License

Personal configuration - feel free to fork and adapt!

## References

- [GNU Stow Manual](https://www.gnu.org/software/stow/manual/)
- [WezTerm Documentation](https://wezfurlong.org/wezterm/)
- [Neovim Configuration](https://neovim.io/)
