# Linux Workstation Dotfiles

Personal configuration files for my Linux workstations.

## Workstations

| Machine | Distribution | Desktop |
|---|---|---|
| Laptop | Arch Linux | Hyprland + Noctalia |
| Desktop | Ubuntu | GNOME |

## Common configuration

- **Neovim** — lazy.nvim, Tree-sitter, Markdown rendering
- **Kitty** — terminal emulator
- **Zsh** — Oh My Zsh and Powerlevel10k
- **Zed** — code editor
- **Git** — version control

## Repository structure

- `.config/` — shared application configurations
- `arch/.config/` — Arch-specific desktop configuration
- `arch/packages/` — Arch Linux package lists
- `ubuntu/packages/` — Ubuntu package lists and manual installation instructions
- Root dotfiles — shared shell and Git configuration

## Package lists

- `explicit.txt` — explicitly installed native packages
- `foreign.txt` — foreign packages, including AUR packages
- `terminal.txt` — selected terminal tools

Package lists are reference inventories, not universal installation manifests.

## Deployment

Configurations are applied manually by copying selected files to the corresponding locations in the home directory.

Back up existing configurations and verify application version compatibility before applying changes.

### Neovim

Requires Neovim 0.12+, a compatible Tree-sitter CLI, Git and parser build dependencies.

Plugin versions are tracked in `lazy-lock.json`.

### Arch Linux

Hyprland uses Lua configuration. Noctalia settings are stored as an exported TOML configuration.

### Ubuntu

- APT for standard terminal tools.
- Snap for Neovim.
- GitHub Releases for Tree-sitter CLI.
- See [manual installation instructions](ubuntu/packages/manual.md).

## Security

Credentials, private VPN configurations, local secrets, caches and generated theme files are not tracked.

Local configuration files:

- `~/.gitconfig.local` — Git identity and authentication settings.
- `~/.config/zsh/secrets.zsh` — private environment variables.
