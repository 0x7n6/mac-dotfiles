# mac-dotfiles

A minimalist, keyboard-driven macOS environment inspired by Arch Linux, dwm, i3wm, and the suckless philosophy.

Built for Apple Silicon, terminal-centric workflows, system administration, software development, and academic writing.

## Philosophy

- Keyboard-first interaction.
- Minimal visual distractions.
- Transparent system telemetry.
- Modular and maintainable configuration.
- Reproducible environment without unnecessary dependencies.
- Preserve functionality over decoration.

## Components

| Component               | Purpose                                    |
| ----------------------- | ------------------------------------------ |
| AeroSpace               | Tiling window management                   |
| SketchyBar              | Custom status bar and workspace indicators |
| JankyBorders            | Active and inactive window borders         |
| macmon                  | Hardware and system telemetry              |
| jq                      | JSON processing                            |
| JetBrainsMono Nerd Font | Typography and workspace icons             |
| Terminal.app            | Native terminal emulator                   |

## Features

- Seven persistent workspaces with icon-based navigation.
- Keyboard-driven window movement, resizing and focus.
- Horizontal, vertical, accordion and floating layouts.
- Monochromatic desktop appearance.
- CPU, GPU, RAM and storage monitoring.
- Temperature, fan speed and power consumption monitoring.
- Network throughput, volume, battery and clock indicators.
- Optional Neovim, VimTeX and Skim integration.

## Installation

Install the dependencies:

```bash
brew bundle --no-upgrade
```

Review the configuration deployment:

```bash
./scripts/install.sh
```

Apply the configuration with automatic backups:

```bash
./scripts/install.sh --apply
```

See `docs/INSTALLATION.md` for additional setup instructions.

## Documentation

- [Installation](docs/INSTALLATION.md)
- [Keybindings](docs/KEYBINDINGS.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Known issues](docs/KNOWN-ISSUES.md)
- [Roadmap](docs/ROADMAP.md)
- [Changelog](CHANGELOG.md)

## Compatibility

Initially tested on an Apple Silicon MacBook Pro with an M1 Pro processor, 32 GB RAM and macOS 27.2.1.

Other hardware, macOS versions and display configurations have not yet been validated.

## Legacy

This project continues the desktop customization philosophy of my original Arch Linux environment.

Previous project: [Arch Linux dotfiles](https://github.com/0x7n8/dotfiles).

Arch never died. It migrated to Darwin.

## Credits

- AeroSpace by Nikita Bobko.
- SketchyBar and JankyBorders by FelixKratz and contributors.
- macmon by Vlad Kens and contributors.
- Nerd Fonts and JetBrains Mono contributors.
- Neovim, VimTeX and Skim contributors.

Third-party components retain their respective licenses.
