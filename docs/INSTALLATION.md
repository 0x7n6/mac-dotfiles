# Installation

## Requirements

- Apple Silicon Mac
- Homebrew
- Git
- AeroSpace configuration version 2
- JetBrainsMono Nerd Font

The initial environment was validated on macOS 27.2.1
with an Apple M1 Pro and 32 GiB of unified memory.

## Dependencies

    brew bundle --no-upgrade
    brew bundle check --verbose

Install the font if it is not already available:

    brew install --cask font-jetbrains-mono-nerd-font

Do not overwrite an existing font installation blindly.

## Configuration deployment

Inspect the installer before running it.

    ./scripts/doctor.sh
    ./scripts/install.sh --dry-run

Apply only after reviewing existing configuration files:

    ./scripts/install.sh --apply

The installer creates backups before copying existing
component configurations. Automatic rollback is not
implemented. Review nested symlinks before deployment.

Avoid keeping both ~/.aerospace.toml and
~/.config/aerospace/aerospace.toml.

## Start services

    open -a AeroSpace
    brew services start felixkratz/formulae/sketchybar
    brew services start felixkratz/formulae/borders

Grant Accessibility permission to AeroSpace when requested.

    aerospace reload-config --dry-run --no-gui
    aerospace reload-config --no-gui
    sketchybar --reload

## Recommended macOS settings

- Disable Stage Manager.
- Use a single native macOS Space per display.
- Disable automatic rearrangement of Spaces.
- Enable automatic Dock hiding.
- Hide the native menu bar when using SketchyBar.
- Enable Smooth resize in Terminal profiles.
- Use AeroSpace fullscreen instead of native fullscreen.

These settings are applied manually.

## Optional academic integration

    brew bundle --file=integrations/neovim/Brewfile --no-upgrade

The VimTeX configuration assumes an existing LazyVim
installation with its LaTeX extra enabled.

Review integrations/neovim/vimtex.lua before merging
it into your existing Neovim configuration.

Skim automatic PDF reload must be enabled manually.
