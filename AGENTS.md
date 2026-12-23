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
- For now, never map anything on the inner thumb keys (the innermost key of each thumb row), on any layer: the user is trying a three-thumb-key layout (see Principle 2 in `LAYOUT.md`).
- Layer lock lights: the whole board lights while a layer is locked only because the Go60's firmware can't light single keys. If per-key or per-layer lighting becomes available, or on a different board that supports it, change it to light only the inner index home keys (G and H).
- Hyper shortcuts always use a right-hand key for the app (Hyper is held on V, on the left hand). Shortcuts that combine an F-key with a modifier get remapped in the apps rather than given room on the keyboard.
- Every change to the layout or firmware settings updates `LAYOUT.md` in the same commit: the description of the affected layers, a numbered entry under "Changes from TailorKey, and why" with the reason, and any new source the user pointed to under "External references".
- After changing `go60/go60.keymap` or `go60/go60.conf`, build the firmware (`nix build .#firmware`; on Linux add `--option sandbox false`, see the README) and run `kb draw` or `keymap parse`/`keymap draw`, so a wrong key position shows up in the drawing.

## Showing layers

- When the user asks to see the layers, send one image per layer (not one tall image with every layer stacked), each drawn with `keymap draw --keys-only -s <Layer>` and the repo's `keymap-drawer/config.yaml`. Include every layer in the keymap that has keys of its own, including ones nothing switches to yet (say which those are); skip the all-transparent flag layers and the Mouse speed layers.

## Nix

- Don't patch or override a package (`overrideAttrs`, overlays, source patches) without approval. Present it as an option first, with its cost.

## Nushell

Older Nushell syntax is common in training data, so double-check anything you write in Nushell (`nix/kb.nu`).

- Use `str lowercase`, never `str downcase`.
- Use `$nu.home-dir`, never `$nu.home-path`.
- Confirm every command, flag and `$nu` field you use exists in the latest Nushell release (`help <command>` with the installed `nu`, or https://www.nushell.sh/commands/). If you can't confirm something, say so instead of guessing.
