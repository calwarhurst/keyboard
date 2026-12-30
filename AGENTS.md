# Agent instructions

## Git workflow

- Never push to `main`, and never commit directly on it.
- Before making changes, check out a new branch from the latest `main`.
- Push that branch and open a pull request into `main`. A human reviews and merges it.
- Never force-push to `main` or rewrite its history.

## Code style

- Never hard-wrap comments. Write each comment on one line, however long, and let the editor soft-wrap it.

## Keymap

- Check ZMK syntax and options against the pinned MoErgo ZMK release (`moergo-zmk` in `flake.lock`), not memory: ZMK changes often.
- Follow the principles in `LAYOUT.md` ("Principles"). If a requested change goes against one, say so; if the user still wants it, update the principle.
- Each hand has four thumb keys: the three on the thumb row plus the lower-row inner key (the 4th from the inner end; Esc and Tab on Base). Count it as a thumb key whenever thumb keys are mentioned.
- Never map anything on the inner thumb keys (the innermost key of each thumb row), on any layer: the user finds them uncomfortable to reach, so each hand uses three thumb keys. This is a design choice, not a trial (see Principle 2 in `LAYOUT.md`).
- Layer lock lights: the whole board lights while a layer is locked only because the Go60's firmware can't light single keys. If per-key or per-layer lighting becomes available, or on a different board that supports it, change it to light only the inner index home keys (G and H).
- Hyper is a one-shot on the left middle thumb's tap (hold: Num), so it works with any letter, left-hand ones included. Shortcuts that combine an F-key with a modifier get remapped in the apps rather than given room on the keyboard.
- Every change to the layout or firmware settings updates `LAYOUT.md` in the same commit: the description of the affected layers, a numbered entry under "Changes from TailorKey, and why" with the reason, and any new source the user pointed to under "External references".
- After changing `go60/go60.keymap` or `go60/go60.conf`, build the firmware (`nix build .#firmware`; on Linux add `--option sandbox false`, see the README) and run `kb draw` or `keymap parse`/`keymap draw`, so a wrong key position shows up in the drawing.
- Layer order matters for KeyPeek's overlay colours: it colours layers 0–5 separately and every layer from 6 up the same. Keep SymbolL, SymbolR, Num, Nav and Mouse at 2–6 (Base 0, Prose 1). A new layer goes after them, and the KeyPeek settings in the home-manager module (PR #7: `visible_layers` and the `layer_color_*` values) must be updated whenever layer numbers change.

## Showing layers

- "smtl" from the user means "show me the layers": draw every layer and send the images as described below.
- When the user asks to see the layers, send one image per layer (not one tall image with every layer stacked), each drawn with `keymap draw --keys-only -s <Layer>` and the repo's `keymap-drawer/config.yaml`. Include every layer in the keymap that has keys of its own, including ones nothing switches to yet (say which those are); skip the all-transparent flag layers and the Mouse speed layers.
- Every time you draw layers, look at the images before sending them and check that every label fits inside its key: no text spilling past a key's edge or overlapping a neighbouring key or legend. The user has asked for this to be fixed several times. If a label doesn't fit, fix it before sending: shorten the label in `keymap-drawer/config.yaml`, or adjust `draw_config` (for example `shrink_wide_legends`, now 5). Check this for new or renamed keys too, not just the layer that changed.

## Nix

- Don't patch or override a package (`overrideAttrs`, overlays, source patches) without approval. Present it as an option first, with its cost.

## Nushell

Older Nushell syntax is common in training data, so double-check anything you write in Nushell (`nix/kb.nu`).

- Use `str lowercase`, never `str downcase`.
- Use `$nu.home-dir`, never `$nu.home-path`.
- Confirm every command, flag and `$nu` field you use exists in the latest Nushell release (`help <command>` with the installed `nu`, or https://www.nushell.sh/commands/). If you can't confirm something, say so instead of guessing.
