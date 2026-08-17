# arh.workspaces

A multi-monitor workspace indicator plugin for [Omarchy](https://omarchy.org/).

![bar-widget](https://img.shields.io/badge/kind-bar--widget-blue)
![version](https://img.shields.io/badge/version-1.0.0-green)

## What it does

Displays numbered workspace indicators in the Omarchy shell bar, with full multi-monitor support. Each monitor shows only its own assigned workspaces, with visual feedback for focused, occupied, and empty states.

### Features

- **Multi-monitor aware** — workspaces 1–6 map to the primary display, 7–12 to the secondary
- **Live state** — indicators reflect focused, occupied, and empty workspaces in real time
- **Click to switch** — click any workspace indicator to jump to it
- **Horizontal & vertical bars** — adapts layout based on bar orientation

## Installation

```bash
omarchy plugin install arh.workspaces
```

Or clone and customize:

```bash
omarchy plugin clone arh.workspaces
```

## Configuration

After installation, add the widget to your bar via `~/.config/omarchy/shell.json` or the bar command:

```bash
omarchy bar add arh.workspaces
```

## Requirements

- Omarchy with Quickshell (Omarchy Quattro or later)
- Hyprland compositor

## License

[MIT](LICENSE)
