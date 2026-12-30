# keyboard

Declarative config for my MoErgo Go60, and the tools to manage it. Cloned to `~/userdata/config/keyboard`, next to the Home Manager config.

The keymap starts from [TailorKey](https://sites.google.com/view/tailorkey) 4.2m macOS (Standard home-row mods) by @moosy, exported from [MoErgo's layout editor](https://my.moergo.com/go60/#/layout/user/65d83019-c714-4b3b-9172-23fad8be19f6). From here on, `go60/go60.keymap` is the source of truth, not the layout editor.

[LAYOUT.md](LAYOUT.md) describes the current layout, every change from TailorKey and why it was made, the sources behind it, and which keyboard techniques (home-row mods, Hands Down's smart-keyboard features) are used or not ([Techniques](LAYOUT.md#techniques)).

## Commands

The Home Manager module (below) installs these.

| Command | Effect |
|---|---|
| `kb flash` | Build the firmware from this checkout, then flash both halves: put each half in bootloader mode when asked |
| `kb build` | Build only. The firmware is `result/go60.uf2` |
| `kb draw` | Draw every layer to `keymap-drawer/go60.svg` and the combos to `keymap-drawer/combos.svg` |
| `kb export` | Write the keymap's layers to `export/go60.json`, in the MoErgo layout editor's JSON format, for the training tools below |
| KeyPeek (app) | On-screen overlay of the active layers. Its editor changes the keyboard directly, so copy changes you keep into `go60.keymap` |

## Training tools

[moosytype](https://moosylog.github.io/moosytype/?kb=go60), [GridFlux](https://moosylog.github.io/gridflux/?kb=go60), [CORTEX](https://moosylog.github.io/cortex/?kb=go60) and [Galactic Keystroke](https://moosylog.github.io/galactic/?kb=go60) (from the [TailorKey site](https://sites.google.com/view/keyboards/learn)) train you on your own layout if you upload it as MoErgo JSON. Run `kb export` and upload `export/go60.json`:

- moosytype: settings, the target layout's JSON upload
- GridFlux: "MoErgo layout JSON"
- CORTEX: the Keyboard tab's import (it reads the letters of the first layer)
- Galactic Keystroke: "Upload MoErgo json", then pick the layer to train

The export reads the keymap directly, so it includes your edits. For TailorKey's unedited layout it matches MoErgo's own JSON key for key. It keeps only the keys, not MoErgo's colours or the macros' definitions, which the tools don't use.

`kb build` and `kb flash` include uncommitted changes to tracked files, so you can try a change before committing it. A new file must be `git add`ed first, or Nix won't see it.

Each push also builds the firmware on GitHub Actions: download `go60.uf2` from the run's artifacts.

## Layout

- `go60/go60.keymap`: layers, behaviours, combos, macros and touchpad settings ([ZMK docs](https://zmk.dev/docs/keymaps))
- `go60/go60.conf`: firmware settings (Kconfig) for both halves
- `keymap-drawer/`: `kb draw`'s output (`go60.svg`, `combos.svg`), and `config.yaml` with the labels it uses for TailorKey's keys, macros and modifiers
- `go60/info.json`: physical key positions, for tools that draw or edit the layout
- `layouts/`: the original TailorKey export from MoErgo's layout editor, kept for reference when TailorKey updates. For the training tools, use `kb export` instead: it has your edits
- `nix/firmware.nix`: the firmware build
- `nix/home-module.nix`: the Home Manager module; `nix/kb.nu` is the `kb` command and `nix/keypeek.nix` packages KeyPeek

## Firmware

The firmware is built with [MoErgo's ZMK fork](https://github.com/moergo-sc/zmk), which has the Go60 board, using MoErgo's own Nix build. The release is pinned in `flake.nix` (`moergo-zmk`); to update, change its tag and run `nix flake update moergo-zmk`.

The left half also gets two modules for [KeyPeek](https://github.com/srwi/keypeek)'s live overlay ([zmk-raw-hid](https://github.com/zzeneg/zmk-raw-hid) and [zmk-keypeek-layer-notifier](https://github.com/srwi/zmk-keypeek-layer-notifier)), plus ZMK Studio. If the Go60 was paired over Bluetooth before KeyPeek support was flashed, re-pair it so KeyPeek can connect over Bluetooth.

On Linux, building with ZMK Studio needs Nix's sandbox off (`--option sandbox false`): its code generator starts with `#!/usr/bin/env python3`, which the Linux sandbox doesn't have. CI does this. macOS's Nix doesn't sandbox builds by default.

## Home Manager

Import the module in the Home Manager flake:

```nix
inputs.keyboard = {
  url = "git+https://github.com/calwarhurst/keyboard";
};

# in the modules list
keyboard.homeManagerModules.default
```

`keyboard.configDir` sets where the checkout is (default `~/userdata/config/keyboard`). `kb` builds from that checkout, so keymap changes don't need a Home Manager switch. Changes to the module itself (`nix/`) reach Home Manager once pushed and `nix flake update keyboard` is run in the Home Manager config.

KeyPeek opens at login (`keyboard.keypeek.startAtLogin`, default on). Its position, distance from the screen edge, key size and when the overlay shows (only while a layer is held for 250 ms or locked, gone as soon as it's let go, never for a touchpad touch) are set in `keyboard.keypeek.settings`, in `nix/home-module.nix`, and written into its `settings.ini` on each switch; if KeyPeek is running and a value changed, it's restarted so it picks them up. Other settings changed in KeyPeek's window are kept. Connecting to the Go60 is still manual: KeyPeek has no auto-connect.
