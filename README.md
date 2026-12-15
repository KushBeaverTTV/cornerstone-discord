# Cornerstone Discord

![Cornerstone Discord](assets/banner.png)

Discord in the Omarchy top bar: mute and deafen without switching windows, and open, hide or close the one Discord window.

> **Status: a small, early widget.** It is written for Omarchy's shell plugin format and needs the `discord-ctl` helper from [cornerstone-desktop](https://github.com/KushBeaverTTV/cornerstone-desktop). It has not been run on a clean Omarchy install. See [What is not finished](#what-is-not-finished).

## What it does

- A bar icon that dims when Discord is closed and shows a red slash when your mic is muted or you are deafened.
- Right-click the icon: toggle mute.
- Middle-click the icon: open Discord, or bring the open window to this workspace.
- Left-click the icon: a small panel with Mute, Deafen, Open, Hide and Close.
- Panel keys: `m` mute, `d` deafen, `o` open.

It does not read or send messages, does not call Discord's API, and does not store any Discord token or password.

## How it works

Mute and deafen send Discord's own keyboard shortcuts (Ctrl+Shift+M and Ctrl+Shift+D) to the Discord window through Hyprland. The Discord web app does not report its mute state, so the widget keeps its own record of what it last sent. If you change mute inside Discord itself, the icon can be wrong until you correct it (see Troubleshooting).

## Requirements

- Omarchy, which runs Hyprland.
- [cornerstone-desktop](https://github.com/KushBeaverTTV/cornerstone-desktop), for the `discord-ctl`, `app-summon` and `webapp-chrome` helpers. Install it first and check that `discord-ctl state` prints a line of JSON.
- Packages: `jq`, `hyprland` (for `hyprctl`), and `libnotify` (for `notify-send`).
- Discord, either the desktop app or Discord's web app in a Chromium-based browser window.

## Install

1. Install cornerstone-desktop and confirm `discord-ctl state` works in a terminal.
2. Add this widget from its repo URL:

   ```sh
   omarchy plugin add https://github.com/KushBeaverTTV/cornerstone-discord.git --enable
   ```

3. It goes to the right side of the bar by default. Move it with Omarchy's plugin and bar settings if you want it elsewhere.

If the helper is missing, the panel says `discord-ctl was not found` instead of looking like a working widget.

## Configure

There are no settings. The widget uses the helper's state file at `~/.local/state/discord-widget/state` (created by the helper).

## Troubleshoot

- **The panel says `discord-ctl was not found`.** Install cornerstone-desktop, then run `discord-ctl state` in a terminal to confirm.
- **Mute or Deafen does nothing and shows "Discord isn't open".** Open Discord first. The widget sends keys only to a Discord window.
- **The icon shows the wrong mute state after you clicked mute inside Discord.** Run `discord-ctl flip-mute` or `discord-ctl flip-deafen`. These correct the indicator only and send no keys.
- **The `discord-probe.sh` test fails.** Run `bash tests/test_probe.sh` from the repo folder and read the line that failed.

## Where this came from and why

It was built for one Omarchy desktop. The mute and deafen shortcuts are Discord's own, so the widget does not need Discord's API or a bot account. The window handling is done by the helpers in cornerstone-desktop, which the other Cornerstone widgets also use.

## Discord's rules

The widget does not use a user token, does not change the Discord client, and does not automate the API. It does press Discord's own shortcuts for you. Discord's Community Guidelines bar self-bots (automation that runs on a user account) and client modification. Discord's published wording does not address simulated shortcut presses directly, so read Discord's current guidelines before you rely on this widget. The code is in `discord-probe.sh` and `Panel.qml`.

## What is not finished

- Not run on a clean Omarchy install. The change in this repo (the missing-helper message and the probe test) has been checked with `tests/test_probe.sh` and a QML lint, not by loading the widget in a running shell. The Discord desktop app is matched by the helper but has not been tested with this widget.
- The mute indicator can drift when mute is changed inside Discord.
- No keyboard shortcut is set by the widget; the keys above apply only while its panel is open.

## Licence

MIT. See [LICENSE](LICENSE). Third-party marks used by this repo, including the Discord logo, are listed in [NOTICE.md](NOTICE.md).
