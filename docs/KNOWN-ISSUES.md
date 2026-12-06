# Known Issues

## Native Terminal tabs

AeroSpace may treat native macOS tabs as separate windows.

References:

- https://github.com/nikitabobko/AeroSpace/issues/68
- https://github.com/nikitabobko/AeroSpace/issues/921

Workaround: use separate Terminal windows through
Option + Return.

## Native fullscreen

Native macOS fullscreen creates a separate Space.
Use AeroSpace fullscreen for managed windows instead.

## Wi-Fi SSID

macOS privacy restrictions may prevent retrieval of
the current SSID. The status bar displays the default
network interface instead.

## Font installation conflicts

Homebrew may refuse installation when matching font files
already exist. Verify the existing font through Font Book.

## Hardware compatibility

The telemetry implementation targets Apple Silicon.
Intel Macs and other hardware configurations are untested.

## Display geometry

Menu bar, notch and external monitor geometry may
require different outer gap values.

## Installer limitations

The installer uses copy-based deployment with backups.
It does not implement transactional rollback or complete
nested symlink protection.

## Validation limitations

Shell syntax, dependencies, active AeroSpace configuration,
running services and installer dry-run were checked.

A clean-machine installation has not yet been validated.
