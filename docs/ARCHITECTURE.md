# Architecture

## Desktop layer

AeroSpace manages virtual workspaces, window focus,
movement, resizing and layouts.

SketchyBar renders workspace state, the active application,
and system telemetry.

JankyBorders provides active and inactive window borders.

Terminal.app remains the default terminal emulator.

## Workspace integration

AeroSpace emits aerospace_workspace_change events.

The SketchyBar aerospace.sh plugin reads workspace
occupancy and focus, updating seven persistent workspace
indicators. Periodic polling provides a fallback update.

Workspace identifiers remain numeric even though
their visual representations use Nerd Font icons.

## Telemetry pipeline

    macmon JSON
        |
        v
    system.sh + jq
        |
        v
    SketchyBar items

The hardware plugin samples CPU, GPU, RAM, temperature,
power, fan RPM and network throughput every ten seconds.

Storage usage is obtained separately through df.

Volume, battery, clock and network interface information
are obtained from native macOS utilities.

## Design principles

- Keyboard-first interaction
- Minimal dependencies
- Monochromatic appearance
- Modular configuration
- No root-level installation
- Explicit backups before deployment

## Academic integration

    Neovim
        -> VimTeX
        -> latexmk
        -> XeLaTeX
        -> Skim

Academic dependencies are optional and separate from
the desktop dependency manifest.
