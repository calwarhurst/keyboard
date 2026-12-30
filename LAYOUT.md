# Layout

What the Go60 layout is, where it came from, and why each change was made. Updated with every layout change; pictures of every layer come from `kb draw` (`keymap-drawer/go60.svg`).

## Starting point

[TailorKey](https://sites.google.com/view/tailorkey/tailorkey?authuser=0) 4.2m for the Go60 (macOS variant, Standard home-row mods) was the starting point: exported from MoErgo's layout editor and vendored into `go60/go60.keymap` (the original export is in `layouts/`). The layout has since diverged a long way from TailorKey and takes more from layouts with fewer keys, like [Miryoku](https://github.com/manna-harbour/miryoku). I disagree with many of TailorKey's design principles, and if I were starting over I'd choose a different starting point. The keymap is edited directly rather than layered on top of TailorKey: it is easier to read one config than a base plus overrides, and whole parts of TailorKey can simply be deleted. The cost is that TailorKey updates have to be merged by hand.

## Layers

| Layer | How to reach it | What it's for |
|---|---|---|
| Base (`HRM_macOS`) | Default | QWERTY with home-row mods |
| SymbolL | Hold Space (right home thumb) | The left half of Getreuer's v2 symbol layer on the left hand; modifiers on the right |
| SymbolR | Hold Backspace (left home thumb) | The right half of Getreuer's v2 symbol layer on the right hand; modifiers on the left |
| Num | Hold the left middle thumb (tap: one-shot Hyper) | Number pad on the right hand; modifiers on the left |
| Function | Hold Num, then V | F1–F12 on the right hand, over Num's numbers |
| Nav | Hold Esc (left lower-row inner key) | Vim-style arrows on the right hand; modifiers on the left |
| Mouse | Hold Enter, or touch either touchpad | Clicks, scroll and pointer speed |
| Media | Hold Tab (right lower-row inner key) | On the left hand: media keys, Bluetooth, lighting, layer switching, reset and bootloader |
| Gaming | Nothing for now (the toggle was removed, 37); the right outer thumb returns to Base | Left half only, for playing with a mouse in the right hand |

Prose (Base without home-row mods, and Space capitalizes sentences: see Techniques, Getreuer's keymap features) and Gaming are still in the keymap, but nothing switches to them since their Media keys and the Gaming combo were removed (37). They're kept on purpose, for later. Autoshift was removed (78).

Hidden layers: MouseSlow, MouseFast and MouseWarp only change the touchpad speed, and ten all-transparent flag layers (`*Hold`, `*Lock`) make the layer lock work. They have no keys of their own.

**Getting there and back:**

| Layer | From Base | Back to Base |
|---|---|---|
| SymbolL | Hold Space (right home thumb) | Let go. If locked: tap Lock again |
| SymbolR | Hold Backspace (left home thumb) | Let go. If locked: tap Lock again |
| Num | Hold the left middle thumb | Let go. If locked: tap Lock again |
| Function | Hold the left middle thumb (Num), then V | Let go. If locked: tap Lock again |
| Nav | Hold Esc (left lower-row inner key) | Let go. If locked: tap Lock again |
| Mouse | Hold Enter (right middle thumb), or touch a touchpad (on for 250 ms after the last touch) | Let go / stop touching. If locked: tap Lock again |
| MouseSlow/Fast/Warp | Hold a home-row key while on Mouse | Let go |
| Media | Hold Tab (right lower-row inner key) | Let go |
| Gaming | No way in for now | Right outer thumb (Space's key on Base) |

Lock is the left outer home-row key, tapped while holding SymbolL, SymbolR, Num, Mouse, Function or Nav.

**Thumb keys:** each hand has four: the three keys of the thumb row plus the lower-row inner key next to them, which is the 4th thumb key counting from the inner end (Esc on the left, Tab on the right on Base). It is pressed with the thumb, so it counts as a thumb key everywhere: in layouts, in the drawings' colours and in these notes. Only three are used on each hand: the innermost thumb key is uncomfortable for me to reach, so it stays empty. That's a design choice, not a trial.

**Home thumb:** the outer thumb key on each hand (third from the inner end of the thumb row) is the home thumb, where the thumb rests: Backspace on the left, Space on the right. Backspace always stays on the left home thumb.

**Primary thumb keys:** on each hand, the three outer keys of the thumb row are the primary thumb keys, because they are the easiest for me to reach: the outer thumb, the middle thumb, and the lower-row inner key next to them (left: under B's column; right: under M, Tab on Base). The inner thumb keys are never used (see Principle 2). A layer whose lower-row inner key is free and whose inner thumb is used has its thumb keys shifted one key outward onto the primary three.

**Layer lock:** while holding SymbolL, SymbolR, Num, Mouse, Function or Nav, tap the left outer home-row key to keep the layer on. The whole board lights up while a layer is locked, in the layer's own colour (see Firmware settings). Tap the key again to unlock, which turns the lights off.

### Base

- Home-row mods, same on both hands from the outside in: Ctrl, Opt, Cmd, Shift (A S D F and ; L K J).
- No number row: digits are on Num (hold the left middle thumb), and their Shift symbols ! @ # $ % ^ & * ( ) are on SymbolL and SymbolR. Left outer column: `=` (top row) and `-` (home row). Right outer column: `\` and `'`. Lower row: only Esc and Tab, the thumbs' lower-row inner keys; the arrows are on Nav. No Home or End: Cmd + ← / → does that on macOS.
- Empty: the number row and the four corner keys. They're empty on every layer except Gaming, and except Media's BT clear all on a pinky corner (the left one now that Media is mirrored), which you put there on purpose.
- Left primary thumb keys, inside out: one-shot Hyper on the middle thumb (hold: Num), Backspace on the outer thumb, the home thumb (Shift + Backspace = Delete; hold: SymbolR; tap then hold repeats Backspace), Esc on the lower-row inner key (hold: Nav). Backspace is on the left home thumb on Base and every layer that passes through to it, Num included. The launcher (Vicinae) is opened with its usual shortcut, Cmd + Space: hold D (Cmd) and tap Space. The left inner thumb is empty. 
- Right thumbs, inside out: empty inner thumb, Enter (hold: Mouse), Space (hold: SymbolL), and Tab on the lower-row inner key under M (hold: Media).
- Hyper (⌘⌃⌥⇧, for app and window hotkeys): tap the left middle thumb, then the letter. It's a one-shot, so any letter works, left-hand ones included (Hyper + A, S, D, F, V). It lets go after the next key, or after 1 s. V is a plain V.

### SymbolL and SymbolR

Pascal Getreuer's v2 symbol layer, 3×5 per hand, split into two layers so each half is held by the opposite thumb (Principle 11):

```
SymbolL (hold Space):      SymbolR (hold Backspace):
  % < > - @                  { } | ^
  ! * / ' &                  ( ) ; "
  ~ + [ ] `                  = ../ ./ z ~/
  thumbs: _ ? \              thumbs: # $ :
```

- SymbolL: left index on `'`. Changes from Getreuer: `` ` `` and `%` swapped, so `` ` `` is on the inner index's bottom key (three backticks open and close a Markdown code block), and `=` and `|` moved to SymbolR (see Principle 19), swapped with `'` (index home) and `@` (inner index top). Left primary thumb keys, inside out: `_` (middle thumb), `?` (outer thumb), `\` (lower-row inner key). Shift Cmd Opt Ctrl on the right home row (J K L ;), held like normal modifiers.
- SymbolR: right index on `(`. The right-hand symbols stay on the four home columns and the thumbs, so the inner index column is empty: Getreuer's ^ moved to the empty pinky top key and # to the lower-row inner key (Tab on Base). $ is on the middle thumb (Enter on Base), because it's common in Nushell and Nix and `($` and `$$` were awkward on the ring finger; `|` took its place on the ring top key, and `=` is on the index's bottom key below `(`: both are usually next to a space (Principle 19). : is on the home thumb (Space on Base), so neither Space nor Enter shows through. Ctrl Opt Cmd Shift on the left home row (A S D F).
- SymbolR has no , or .: Base has them one key below the home row. Its middle and ring bottom keys, where they were, type `../` and `./` (Nushell paths) as one key each, and the pinky bottom key next to them types `z ~/` (zoxide's `z`, starting from the home directory).
- Each has its own lock on the left outer home-row key.
- What they're tuned for: Nix, Nushell (interactive: lots of `.` and `/`, with `./` and `../`), Markdown (repeated `#` for headings and three backticks for code blocks), Helix's normal-mode keys (`:` `/` `?` `*` `%` `<` `>` `[` `]` `;` `,` `|` `!` `"` `~` `` ` ``), common TUI keybindings (`?` for help or the command palette, `/` to search, `:` for commands, `q` to quit), then Python and F#. `?` also comes up a lot when prompting AI agents, so it stays on a primary thumb key. The languages come from what I write by hand and from the language servers set up for Helix in home-manager-config (Nix, Markdown, Python, F#, Typst, Nushell, YAML, TOML, JSON, Just). Symbol counts from code files are not used: most code is AI-generated now, so the symbols in it weren't typed. Real usage data is still to be collected (see Possible future improvements).
- Shift does nothing on the symbol keys: every shifted symbol has its own key, so the unshifted ones (`` ` `` `-` `/` `=` `[` `]` `;` `'` `\`) ignore Shift.

### Media

[Miryoku's media layer](https://github.com/manna-harbour/miryoku/tree/master/docs/reference#media), mirrored onto the left hand and held from Tab. Volume, playback and screen brightness all go left to decrease (or go back) and right to increase (or go forward). Shift (right home row) gives a key's second action.

```
          pinky     ring      middle    index   inner
top:      (empty)   Bright −  Bright +  Dictation (empty)
home:     Prev      Vol −     Vol +     Next     (empty)
bottom:   BT 3      BT 2      BT 1      BT 0     USB/BT
corner:   BT clear all (left pinky corner)
thumbs:   Play/Pause (outer), Mute (middle)
```

- Prev, Vol −, Vol +, Next run left to right, as in Miryoku; screen brightness sits above the volume keys, the same way round.
- BT 0–3: tap selects the profile, double-tap disconnects it, Shift + tap selects and clears it. USB/BT toggles the output; Shift + it forces USB.
- Dictation taps Right Cmd twice: set macOS's dictation shortcut to "Press Right Command Key Twice" (System Settings → Keyboard → Dictation → Shortcut). Base's left Cmd (D) never triggers it, but the right-hand Cmd keys (K on Base, and the Cmd on SymbolL and Media) are Right Cmd, so tapping one twice on its own would too.
- BT clear all is on the left pinky corner, at the end of the Bluetooth row: it unpairs every device, so a hard-to-reach key guards against pressing it by accident.
- Right hand: Shift Cmd Opt Ctrl on the home row (J K L ;); nothing else.
- Each half: bootloader on the top-row outer key, reset on the home-row outer key.
- No keyboard backlight keys: they aren't needed for touch typing. The backlight is off at power-on and stays off. If it was on when the firmware was flashed, the keyboard's saved lighting state keeps it on until settings are reset (flash the settings-reset firmware to both halves).

### Num

- Right hand, on the home columns: 4 5 6 on J K L (index, middle, ring), − + = on the pinky column:

```
÷ 7 8 9 −
× 4 5 6 +
. 1 2 3 =
  0
```

- 0 is under 1, on the lower-row inner key under M (a thumb key, Tab's key on Base). . is left of 1, on N's key (inner index column). = has no Shift action, as on the symbol layers.
- Shift + 7 gives ( and Shift + 8 gives ), so a whole calculation can be typed in the launcher's calculator with Num locked (Shift is the left home row's F on Num). Not on 4 and 5, so Cmd + Shift + 4 and 5 (macOS screenshots) still work.
- Hold V (below F) for Function.
- ÷ and × are on Y and H (the inner index column), above . on N. Enter and Space show through from Base on the right middle and outer thumbs.
- Left hand: Ctrl Opt Cmd Shift on A S D F, in Base's home-row-mod order, held like normal modifiers (for Cmd + 1, Shift + arrows over numbers and the like). Otherwise empty, apart from the lock key and the held Backspace thumb.

### Function

Hold Num (left middle thumb), then hold V, the key below the left index home key. The F-keys sit on the right hand over Num's numbers, each F-key on its digit, with F10–F12 down the pinky column right after F9, F6 and F3:

```
          index  middle  ring  pinky
top:      F7     F8      F9    F10
home:     F4     F5      F6    F11
bottom:   F1     F2      F3    F12
```

Num's Ctrl Opt Cmd Shift on A S D F show through, so Cmd + F5 and the like work. Lock on the left outer home-row key; everything else is empty.

### Nav

Hold Esc (left lower-row inner key).

```
left home row:   Ctrl Opt Cmd Shift   (A S D F)
right top row:   Homerow labels, Homerow scroll   (U above the index home key, I next to it)
right home row:  ←  ↓  ↑  →           (H J K L, as in Vim)
right bottom row: scroll ← ↓ ↑ →      (N M , ., below the arrows; Shift + them: 3x faster)
right home thumb: R click             (Space on Base)
```

The right click on the right home thumb opens the context menu. macOS has no context-menu key, so it's a mouse right click: the menu opens at the mouse pointer, not at the text cursor. On NixOS or Windows the Menu key (`K_APPLICATION`) would open it at the text cursor instead.

- Modifiers are plain ones, held like Num's (Shift + arrows selects, Opt + arrows moves by word, Cmd + arrows to line or document ends).
- Lock on the left outer home-row key, as on the other held layers.
- Scroll: Shift (F) + a scroll key scrolls 3x faster. Shift is hidden from the Mac while it scrolls, because macOS turns Shift + scroll into sideways scrolling; it comes back afterwards for Shift + arrows.
- The scroll keys replace [Homerow](https://www.homerow.app)'s scroll mode for everyday scrolling: they scroll whatever is under the pointer, from Nav, without a mode to enter and leave.
- Homerow (U): F16, set as Homerow's click-labels shortcut in home-manager-config (`programs/homerow.nix`) instead of its default Cmd + Shift + Space. The Mac has no F16 key and nothing else uses it, so the shortcut can't clash with an app's. Type a label on Base to click.
- Homerow scroll (I): F17, set as Homerow's scroll-mode shortcut in home-manager-config instead of its default Cmd + Shift + J. For picking which pane scrolls: in scroll mode, Tab (or a number) moves to the next scrollable pane in the active window. Let go of Nav after tapping it; while scroll mode is on, Homerow's keys work as normal on Base.
- No Page Up / Page Down: I prefer fast, smooth scrolling to jumping a page at a time.
- No Home / End: I use `g` / `G` in Vimium in the browser, and Cmd + arrows in other apps.

### Mouse

- The right touchpad moves the pointer; the left one scrolls (at 1/16 of TailorKey's speed). Touching either turns the Mouse layer on for 250 ms, or until a key other than Mouse's own (Lock, the sticky modifiers, Slow Warp Fast, the clicks) is pressed: then it goes off at once, so a layer hold or a typed letter right after a touch works normally.
- Keys Mouse doesn't use are transparent, so Mouse never blocks the layer under it.
- Tapping a sticky modifier keeps Mouse on, even after the touchpad's 250 ms, until a click or a key Mouse doesn't use. The modifier lasts as long (5 s at most), so Cmd + click works however long the reach to the touchpad takes. Each click ends with a tap of F24, a key the Mac doesn't have, because only a key press ends ZMK's sticky keys; that releases the modifiers and the lock.
- Sticky Ctrl Opt Cmd Shift on A S D F, where Base has its home-row mods.
- No scroll keys: scroll is on Nav, below the arrows (the left touchpad scrolls too).
- Slow, Warp and Fast on X C V.
- Left click on the outer thumb, right click on the middle thumb.
- No pointer-move keys, cut/copy/paste or back/forward.

### Combos (on Base)

Drawn in `keymap-drawer/combos.svg`.

| Keys | Result |
|---|---|
| Backspace + Space (both home thumbs) | Caps Word: capitals until the end of the word |

### Drawing colours

Gray: unmapped. Yellow: numbers. Green: arithmetic (- + * / on SymbolL) and every non-number key of the numpad on Num (- + * / = .), drawn as the plain characters so they're the same size as the numbers. Lavender: F-keys. Mint: navigation. Orange: editing (⌘Z/X/C/V). Pink: the text keys Space, Enter, Tab and Backspace, and every mapped thumb key on Base, the lower-row inner keys included (so the Launcher and Esc are pink there too). Bright orange: symbols on Base and Prose (= - \\ ; ' , . /). Blue: modifiers and Hyper. Salmon: keys whose only job is reaching or switching a layer (the Launcher/Media thumb, locks, layer switches). Teal: media, brightness and backlight. Tan: Bluetooth, output, reset, bootloader. Lime: mouse. Red: the thumb key held to reach the layer, drawn as a transparent ▽ on every layer (Symbol, Num, Function, Nav, Mouse, Media). On the Symbol layer, after Getreuer's drawing: pink comparisons (! < > =), green arithmetic, gold brackets, blue , and .; other symbols and letters are white. The small word on a key's bottom edge is always what holding the key does: a layer (Symbol, Num, Function, Nav, Mouse, Media) or a modifier (Ctrl, Opt, Cmd, Shift, Hyper). The small word on the top edge is what Shift does (or, on a Lock key, the layer it locks). Any other explanation sits on the key itself (Sticky Ctrl, Scroll ↑, Slow speed, Light on/off), or is left out where the icon says it (dictation's microphone). Keys are drawn as keycaps with a darker rim, like the keyboard-layout-editor drawings in Getreuer and Miryoku.

### Firmware settings

- Backlight: full saturation, minimum brightness (2%), off at power-on. It's only used as the layer lock indicator, in a colour per layer: SymbolL red, SymbolR orange, Num yellow, Nav green, Mouse blue, Function purple (`LOCK_*` in the keymap). Locking a layer turns it on in that colour, unlocking turns it off. There are no other lighting keys. A lighting state saved on the keyboard can bring it back on at power-on (for example after switching off with a layer locked); lock and unlock any layer to clear it.
- Per-key lighting: the Go60's firmware (MoErgo's ZMK) can only light the whole board, so the lock indicator lights everything. **Change this** when per-key or per-layer lighting becomes available in the firmware, or on a different board that supports it: light only the inner index home keys (G and H) while a layer is locked.
- ZMK Studio and KeyPeek's live layer overlay are enabled on the left half.
- Bluetooth packets are the biggest Bluetooth allows (data length 251, MTU 247; ZMK's defaults are 69 and 65), so KeyPeek can read the 27-layer keymap over Bluetooth within its 3 s limit.
- Layer order: Base 0, Prose 1, SymbolL 2, SymbolR 3, Num 4, Nav 5, Mouse 6, then MouseSlow, MouseFast, MouseWarp, Gaming, Media, Function, the hold and lock flag layers, and MouseTouch and MouseStick. KeyPeek has a colour for each of layers 0–5 and one shared colour for 6 and up, so SymbolL, SymbolR, Num, Nav and Mouse get their lock-light colours in the overlay (set in the home-manager module, PR #7), and Function, Media and Gaming share Mouse's blue. ZMK also needs Function above Num, each lock flag layer above its layer, and Prose below the held layers.

## Techniques

Keyboard techniques from the sources under External references, and whether this keymap uses them. Every ZMK option named here exists in the pinned MoErgo ZMK release.

Key: ✅ in use · 🟡 partly · ⏸️ in the keymap but can't be reached for now · ❌ not in use · 🚫 you turned it down

"Your call" only says something where you asked for or turned down the technique; otherwise it wasn't discussed.

### Home-row mods

Checked against Getreuer's [Home row mods are hard to use](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) (2026-10-04), [Sunaku](https://sunaku.github.io/home-row-mods.html) and Hands Down. The home-row mods are TailorKey's eight `HRM_*_v1_TKZ` hold-taps in `go60/go60.keymap`, with Ctrl Opt Cmd Shift from the outside in on each hand.

| | Technique | Source | In this keymap | Your call |
|---|---|---|---|---|
| ✅ | Home-row mods: Ctrl, Shift, Opt, Cmd as hold-taps on the home row | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Hands Down](https://sites.google.com/alanreiser.com/handsdown), [Sunaku](https://sunaku.github.io/home-row-mods.html) | TailorKey's Standard HRMs | |
| ✅ | Same-hand keys settle a home-row key as a letter (QMK's Chordal Hold, ZMK's `hold-trigger-key-positions`) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Sunaku](https://sunaku.github.io/home-row-mods.html) | Each HRM lists the other hand's keys and the thumbs as its trigger keys | |
| ✅ | Wait for the other hand's key to be released (`hold-trigger-on-release`), so several mods on one hand can be held together | [Sunaku](https://sunaku.github.io/home-row-mods.html) | On every HRM | |
| ✅ | Tapping term about 250 ms, tuned per finger | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Sunaku](https://sunaku.github.io/home-row-mods.html) | Index 190, middle 210, ring 240, pinky 280 ms (TailorKey's; Sunaku's are 180 / 210 / 240 / 270) | |
| ✅ | During fast typing, home-row keys settle as letters at once (QMK's Flow Tap, ZMK's `require-prior-idle-ms`) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Sunaku](https://sunaku.github.io/home-row-mods.html) | 100 ms on the index fingers, 150 ms on the others (Sunaku uses 150 on all) | |
| ✅ | Tap then hold repeats the letter (Quick Tap, `quick-tap-ms`) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Sunaku](https://sunaku.github.io/home-row-mods.html) | 300 ms on every HRM | You found holding `j`/`k`/`l` gives Shift/Cmd/Opt instead of repeating in Helix and browsers; tap-then-hold is the workaround, and no setting was changed |
| ✅ | No tap dances for HRMs | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Plain hold-taps | |
| ❌ | Mods at full typing speed: a key pressed and released inside the hold makes it a mod (QMK's Permissive Hold, ZMK's `flavor = "balanced"`) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | TailorKey uses `tap-preferred` (as Sunaku does), so a home-row key only becomes a mod once its tapping term runs out. Getreuer calls balanced "the essential option" for fast typing | Offered, not decided yet |
| ❌ | Mods apply on key down while undecided, so Shift + click has no lag (QMK's Speculative Hold, ZMK's `hold-while-undecided`) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Not set | Offered, not decided yet |
| ❌ | A hold released with no other key types the letter (Retro Tapping, `retro-tap`; Sunaku's "Shift forgiveness" with `hold-while-undecided`) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Sunaku](https://sunaku.github.io/home-row-mods.html) | Not set; Getreuer doesn't recommend it with timeless-style HRMs | |
| ❌ | Cancel a mod pressed together with a key on the same hand (Sunaku's bilateral enforcement) | [Sunaku](https://sunaku.github.io/home-row-mods.html) | TailorKey's Standard variant leaves it out | Compared when you asked about Sunaku; no change asked for |
| ✅ | Caps Word: capitals until the end of the word | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Hands Down](https://sites.google.com/alanreiser.com/handsdown) | Backspace + Space (both home thumbs) | You asked for it in place of Caps Lock (75) |
| ❌ | Sentence capitalisation (Sentence Case, or a ". + one-shot Shift" macro) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Not here; Sentence Case is a QMK module | |
| ❌ | Comma-Media: comma then a letter capitalises it, double comma is Caps Word, hold comma is Caps Lock | [Hands Down](https://sites.google.com/alanreiser.com/handsdown) | Not here | |
| ⏸️ | A gaming layer without HRMs, since HRMs add input lag | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Gaming exists | You removed its toggle for now and asked to keep the layer for later (37) |
| ⏸️ | Prose layer: Base without HRMs | TailorKey | Exists | Same as Gaming (37) |
| 🚫 | Auto Shift (hold a key for its shifted character) instead of Shift | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Removed | Nothing switched to the layer, so you had it removed (78) |
| 🟡 | Mods in the same positions on every layer | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Num, Mouse and SymbolR have them on the left home row and Media and SymbolL on the right home row, in Base's order; Function shows Num's through | You asked for Mouse's to match Base, then moved them to the left hand (46, 47), and asked for them on Num (53) |
| 🟡 | One-shot (Callum-style) mods on a layer | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Hands Down](https://sites.google.com/alanreiser.com/handsdown) | Only Mouse's sticky Ctrl Opt Cmd Shift on the left home row | You asked for their Base positions, then the left hand (46, 47) |
| 🟡 | One-shot Hyper and Meh (tap, then the letter) | TailorKey | One-shot Hyper on the left middle thumb; no Meh | You asked for tap-then-letter Hyper on the right inner thumb (1), then moved Hyper to a hold on Esc and emptied that thumb (35), then removed the M + Tab one-shot Hyper because Hyper was already on a thumb and the one-shot Meh because you don't use it (36), then moved Hyper's hold to V (54), then asked for a one-shot Hyper on the left middle thumb, for Hyper with left-hand letters (90), and removed the V hold (91) |
| ❌ | A dedicated Shift key besides the HRM, or mods on the thumbs | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Hands Down](https://sites.google.com/alanreiser.com/handsdown) | The thumb Shift went in change 5: the F and J HRMs already give Shift | |
| ❌ | Home row layers (layer-taps on the home row) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | Layers are held from thumb keys | |
| ❌ | Bottom-row mods | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html), [Hands Down](https://sites.google.com/alanreiser.com/handsdown) | Mods stay on the home row | |
| ❌ | Repeat key instead of tap-then-hold | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | `&key_repeat` isn't used | |
| ❌ | Calibrate the tapping term (rpnfan's tap-timeout calibrator) | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | The values are TailorKey's defaults | |
| ❌ | Eager debounce and short pre-travel switches, to cut lag | [Getreuer](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html) | `go60.conf` keeps ZMK's default debounce | |

### Hands Down's smart-keyboard features

From the [Hands Down home page](https://sites.google.com/alanreiser.com/handsdown) by Alan Reiser. Hands Down is a family of alpha layouts; Reiser describes these features as add-ons that work with any layout, though his are tuned to Hands Down's letter positions. Its home-row-mod advice (HRMs, Callum mods, bottom-row mods, Comma-Media, Caps Word) is in the table above.

| | Technique | In this keymap | Your call |
|---|---|---|---|
| ❌ | A Hands Down alpha layout (Neu is the recommended one) instead of QWERTY | Base is TailorKey's QWERTY | |
| ❌ | A letter on the thumb opposite Space (T, R, N, H or E in the "thumbs up" variants) | The thumbs hold layers and editing keys | |
| ❌ | Combos for shortcuts (cut, copy, paste, select all, quit, find and more) in their QWERTY spots | Caps Word is the only combo | You removed the F-key, Ctrl-Tab and Cmd-Tab combos (36), and the cut/copy/paste keys on Num (42) and Mouse (46) |
| ❌ | Diacritic combos placed around the letters they change | Not here | |
| ❌ | H-digraph combos (TH CH WH SH GH PH) | Not here | |
| ❌ | Pronoun combos (I'll, you'll, we'll …), which respect Shift and Caps Lock | Not here | |
| ❌ | 10-key combos on the number layer (currency, time, equations, Tab, Esc, Num Lock) | Not here | |
| ❌ | Adaptive Keys: a fast roll sends a different, more likely letter pair to avoid same-finger bigrams, scissors and stretches | Not here; ZMK has no built-in version | |
| ❌ | Linger Keys: hold a little longer for more (Q gives "Qu", linger for Q; paired brackets and smart quotes) | Not here | |
| 🚫 | Semantic Keys: one key sends the right shortcut for the host OS, switchable on the keyboard | Not here; shortcuts are macOS ones (⌘C, Cmd + ←) | You chose macOS shortcuts for now while asking about your Windows work computer (Principle 8) |
| ✅ | Layers for symbols, numbers and navigation, borrowing from Seniply and Miryoku | SymbolL and SymbolR (Getreuer), Num, Function and Media (Miryoku's shapes), Mouse | You asked for each of these designs (7, 15, 42, 43) |
| ❌ | Host-side helpers (Karabiner-Elements, AutoHotkey, kmonad, TextExpander) | Nothing in this repo | |

### Getreuer's keymap features

From [Pascal Getreuer's QMK keymap](https://github.com/getreuer/qmk-keymap#my-keymap), where each feature is a QMK community module. QMK modules don't run on ZMK, so each one needs a ZMK module or a port.

| | Technique | In this keymap | Your call |
|---|---|---|---|
| ⏸️ | [Sentence Case](https://getreuer.info/posts/keyboards/sentence-case/index.html): Shift the first letter after a word, `.` `?` or `!`, and a space | On the Prose layer's Space only, from [zmk-sentence-case](https://github.com/rafaelromao/zmk-sentence-case) (Rafael Romão, MIT, 2026), added to the firmware build like the KeyPeek modules. After `.` `?` or `!` (within 2 s), Space arms a one-shot Shift that only a letter A–Z uses (within 1 s). Simpler than Getreuer's: it doesn't check that a word came before the punctuation or skip `e.g.`, `vs.` and `etc.`, and has no on/off switch, so it lives on Prose and Base's Space stays plain (code and Helix commands are never shifted). Nothing switches to Prose yet | You asked whether it can be done (55), then for it on the Typing layer, renamed Prose (56) |
| ⏸️ | Comma leader ([Super Leader](https://getreuer.info/posts/keyboards/super-leader/index.html)): the comma key is also a leader key, so `,` followed by a short key sequence does an infrequent action, and `,` followed by Space or anything that isn't a sequence types normally | Not implemented. A potential feature: urob's [zmk-leader-key](https://github.com/urob/zmk-leader-key) module (v0.3) works with MoErgo's ZMK. It can't hold the comma back the way Getreuer's version does, so each sequence would start by deleting it | Not for now, because of comma-delimited alphanumeric data (CSV, lists like `a,b,c`): a comma followed directly by a letter or digit could set off a sequence instead of typing (84) |

## Principles

Derived from the changes below; new changes should follow them, or update them.

1. **Backspace and Space live on the home thumbs.** The outer thumb key on each hand is where the thumb rests; Backspace is always on the left one and Space on the right one. Rearranging other thumb keys never moves them. (31)
2. **Reach decides placement.** The three outer keys of each thumb row (outer thumb, middle thumb, lower-row inner key) are the primary thumb keys, because they are the easiest for me to reach; fill them first and the inner thumb last. The four corner keys are hard to reach, so they stay empty, except for a rarely used, destructive key where a hard reach guards against accidents (BT clear all on Media). (Changes 6, 23, 37)
   - **Never use the inner thumb keys.** Each hand uses three thumb keys (outer thumb, middle thumb, lower-row inner key). The innermost thumb key is uncomfortable for me to reach, so nothing goes on it on any layer. This started as a trial (42) and is now a design choice (90).
3. **Remove what isn't used.** Delete keys, layers and features I don't use rather than keep them just in case: the Cursor layer, lighting effects, hue and saturation keys, Home and End, Gaming's right half. (4, 10, 14, 18, 19)
4. **One place for each thing.** Don't duplicate a key on the same layer or across Base without a reason: Tab only on the thumb, one 0 on Num and Enter only on its thumb, and Shift doesn't reach symbols that already have their own key on the symbol layers. (13, 21, 25)
5. **One way to do each thing.** Locking a layer is always the same key (left outer home-row key while holding the layer); returning to Base from a locked layer is always that same key again. (16, 82)
6. **Group by concept, mirror what I know.** Related keys sit together and follow familiar patterns: media mirrors the arrow keys, Bluetooth keys are together on one row, F-keys sit over the numbers, navigation and editing on the left of Num with the numbers on the right. (8, 12, 15)
7. **Follow proven designs.** Borrow from established layouts (TailorKey, Getreuer's symbol layer, Miryoku's media layer, Sunaku's home-row mods) instead of inventing, and note the source. (7, 15)
8. **macOS first.** Use macOS conventions (Cmd + arrows instead of Home/End, Cmd + Space for the launcher) until Windows or NixOS support is worth the work.
9. **Comfortable defaults.** Fast actions shouldn't be twitchy: slow scrolling by default, dim red backlight at startup. (2, 10)
10. **Drawings show what I think, not what the firmware calls it.** Label keys as I conceptualise them (⌘C, not Cmd+C or a clipboard icon), use icons where they're clearer than words (volume, media, brightness, operators), drop clutter (no "KP"), show what Shift does, gray out unmapped keys and colour groups of keys. (24, 26)
11. **Hold with one hand, reach up with the other.** Inspired by Miryoku, where a layer's thumb key is on the opposite hand from the layer's keys: while a thumb holds a layer, avoid tapping keys above the home row on the same hand, because reaching up while that thumb is pressed in strains the hand. Do it only when it can't be avoided. Every held layer follows it now: Symbol is split into SymbolL and SymbolR, each held by the opposite thumb, and Media is mirrored onto the left hand and held from the right Tab key. The bootloader keys on each half's outer column are the exception, being rarely used. (65, 69)
12. **Chords stay flat.** A chord (keys held together, including layer and modifier holds) shouldn't span more than 3 rows, and if it uses more than one of the four fingers (index, middle, ring, pinky; the thumb doesn't count), those fingers are all on the same row. Counted per hand, with the thumb keys (the thumb row and the lower-row inner key) as one row for the 3-row limit: a thumb hold plus home-row modifiers plus a home-row key is fine, and a thumb hold plus one finger on any row is fine. How Function on V keeps to it: shortcuts that combine an F-key with a modifier get remapped in the apps, so Function (held on V) never needs Num's modifiers. (67, 68)
13. **No same-finger vertical combos.** Some layouts put combos on two vertically adjacent keys pressed together with one finger (for example a key and the one below it). I'm not a fan: pressing two keys at once with one finger doubles the force needed. None are used here; the only combo, Caps Word, is both outer thumbs. (73)
14. **Build it yourself.** Shaping the layout myself, one decision at a time, makes it easier to learn than adopting a finished one: I remember why each key is where it is, and the reason brings the position back. That's also why every change below records its reason. (83)
15. **Inward rolls for common programming bigrams.** From [Getreuer's symbol layer design principles](https://getreuer.info/posts/keyboards/symbol-layer/index.html#design-principles): the symbol pairs and triples most common in the languages I use most (Nix, Nushell, Markdown, Helix; see SymbolL and SymbolR) should be inward rolls, typed on one hand moving from the pinky toward the index finger. (85)
16. **Outward rolls for the less common ones.** Not every bigram can roll inward; the rarer ones get the outward rolls. (85)
17. **Group bracket pairs.** Opening and closing brackets sit together in a logical order ( `( )`, `{ }`, `[ ]`, `< >` ), which makes the layer easier to learn. (85)
18. **No double-tapped symbols on the pinkies.** Symbols that are often typed twice or more in a row (`--`, `**`, `//`, `##`, three backticks, `''`, `==`) go on stronger fingers or the thumbs. (85)
19. **Symbols next to a space go on SymbolR.** SymbolL is held on Space, so a symbol typed right after a space means tapping Space and then holding it, which Space's quick-tap window (150 ms) can turn into a repeated Space; and a symbol followed by a space means letting go of Space and tapping it again with the same thumb. Symbols usually next to a space (`=`, `|`, `"`, `(`, `#`, `{`, `}`, `:`) go on SymbolR, held by the other thumb. SymbolR doesn't pass Space through (`:` keeps the right home thumb), so Space still needs the left thumb released first. (87)
20. **Every change is written down.** This file is updated with each change and its reason, and any outside source goes under External references.
21. **Group by concept, but don't let a group own a layer.** Grouping keys by concept (numbers together, media together) makes a layout easier to learn. But don't limit a layer to one group of keycodes: doing that leads to filling its spare keys with keycodes nobody needs, and to overlooking prime spots for keys that are used often. (93)
22. **Keep chords that are already memorized.** Shortcuts like Cmd + C or Cmd + Shift + 5 stay as chords through the home-row mods. Some layouts give such actions their own keys to save fingers, but I'd rather keep the muscle memory and spend the space on shortcuts I haven't memorized or that are awkward to press, where seeing the key in the drawing helps more. (98)

## Changes from TailorKey, and why

In order. PR numbers are in this repo.

1. **Inner right thumb is Hyper (#2, fixed in #6).** It was Right Option. App and window hotkeys are Hyper + letter, and a tap-then-letter Hyper is easier than holding four modifiers. The fix in #6: ZMK holds only the last modifier of a combined modifier key as a real key, so `&sk LG(LA(LC(LSHFT)))` sent only Shift with the next key; Hyper and Meh now press each modifier as its own key.
2. **Left touchpad scrolls slower (#4, then #9).** TailorKey's scroll was far too fast on macOS and triggered while typing. Now 1/16 of the original, with the slow, fast and warp layers scaled the same way.
3. **Right touchpad pointer is faster (#5).** TailorKey's MouseFast speed became the normal speed.
4. **Cursor layer removed (#9).** Hold Backspace opened a text-editing layer that wasn't used and mostly duplicated keys already on Base and Num. Backspace is now plain Backspace.
5. **Left thumbs reworked (#9).** The inner thumb was Shift, which the F and J home-row mods already give, so it became Esc (tap) and Media (hold). Shift + Backspace became Delete, which freed the Delete thumb for Tab (hold: Num).
6. **Corner keys removed (#9).** All four corners are hard to reach. Their keys moved or went: Esc to a thumb, F11 to Num, the back and forward mouse buttons elsewhere on Mouse.
7. **New Symbol layer (#9).** Replaced with Getreuer's v2 design: frequent symbols on the home row, often-doubled symbols off the pinkies, common pairs such as `->`, `!=` and `()` as easy rolls. `_`, `\` and `?` went on the free left thumbs.
8. **Media and Media (#9).** Media keys were spread across Media's number row. They're now under the right hand's home position, grouped by kind (rows) and direction (columns). Media moved from a pinky key to the left inner thumb.
9. **Layer lock (#9).** Locking a layer while holding it. A single thumb key for every layer can't work, because the thumb holding the layer is busy, so the lock is the left pinky's outer home-row key on each lockable layer. ZMK turns a held layer off when its key is released, so these layers are switched on through conditional layers from a hold flag and a lock flag.
10. **Lighting trimmed (#9).** Only backlight on/off and brightness are kept; effect, speed, hue and saturation keys were removed, and the colour is fixed to red in `go60.conf`.
11. **Bluetooth clear keys on the left (#9).** Next to the other Bluetooth keys instead of on the right half.
12. **F-keys stay on Num (#9).** A separate Function layer on hold Backspace was tried and dropped: F-keys are rarely used (none of the configured apps bind them), so they don't need a prime key. F11 and F12 moved to the right outer column because the corners are gone.
13. **Left pinky Tab removed (#9).** Tab is on the thumb.
14. **Gaming is left-hand only (#9).** Games are played with a mouse in the right hand, so the Gaming layer's right half is empty. The left half is TailorKey's: Esc and 1–5 on the number row; Tab Q W E R, Shift A S D F and Ctrl Z X C V, shifted one column outward from Base so W A S D sit under the ring, middle and index fingers; Enter, `, B, T, G and Alt on the outer and lower keys; Space, Shift and Ctrl on the thumbs.
15. **Media's right hand follows Miryoku's media layer (#9).** Media on the home row mirrors the arrow keys (previous / volume down / volume up / next, index to pinky), Bluetooth profiles and output on the bottom row, lighting on the top row, play/pause and mute on the thumbs. Shift selects each key's second action (clear a profile, force USB, lower the backlight), so one key does both and the BT Clear key went. Modifiers on the left home row make Shift reachable. Screen brightness took the free top-row keys. Autoshift moved to the left outer thumb (Backspace) to free the right thumbs; Media + Space still returns to Base.
16. **One way to lock a layer (#9).** Locking is always the left outer home-row key while holding the layer key (Symbol, Num, Mouse). The extra locks (Media + Tab for Num, and a lock on the Mouse layer's Enter thumb) were removed. Autoshift and Prose aren't held layers, so Media + Backspace and Media + → still switch to them.
17. **= and - on the left pinky (#9).** TailorKey had them in the corners, which were removed, leaving them only on the Symbol layer. They're now on the left pinky's outer column, `-` directly left of A and `=` above it, in the keys freed by Tab and Media. Autoshift gets the same keys with hold-to-shift. On Symbol, Num and Mouse the `-` key is still the layer lock.
18. **Arrows outward, no Home/End, Esc and Tab swapped (#9).** Home and End went (Cmd + ← / → does the same on macOS), and the arrows moved one key outward into their places: ← → under the left ring and middle fingers, ↑ ↓ under the right middle and ring fingers. The combos stay on the same physical keys, so some now use the emptied inner lower-row keys. Autoshift's `[` on the right lower row was removed so ↓ shows through. Esc and Tab swapped thumbs (Esc on the middle thumb, Tab on the inner one); the holds stayed put, so Esc's thumb still holds Num and Tab's holds Media.
19. **Gaming trimmed to the keys around the hand (#9).** Only the number row, the home positions (Shift, A, S and W for the middle finger, D) and the keys right next to them are left: Esc 1–5, Tab Q W E, ` Shift A S D F, Ctrl Z X C. B, V, T, Alt, the outer Enter and the top-row R went. The four thumb keys (the three thumbs plus the lower-row inner key) carry common game actions instead of Shift and Ctrl, which the pinky already has: Space, R (reload) and G on the thumbs, Enter on the lower-row inner key. The B + lower-row-inner combo still toggles the layer.
20. **Gaming adjusted (#9).** R and V are back where TailorKey had them (top-row and bottom-row index-reach keys). Esc and Ctrl moved to thumbs (Space, Ctrl, Esc on the three thumbs) and G went back to the lower-row inner key; ` and the pinky's Ctrl were removed, and Enter is gone from the layer. The toggle combo is now V + G on this layer.
21. **No Shift on the Symbol layer (#9).** Shift + a Symbol key used to type its shifted character, which is already on the layer as its own key, and the drawing showed those shifted characters, which was confusing. The layer's unshifted symbols now ignore Shift (mod-morphs `ns_*` that mask it), and their drawing has no Shift labels.
22. **Launcher on the left inner thumb, Tab under M (#9).** The inner thumb taps Cmd + Space, Vicinae's toggle shortcut, and still holds Media. Tab moved to the empty right lower-row key under M. A keyboard can only send keystrokes, so the launcher is reached through its shortcut; the shortcut is set in Vicinae's config in home-manager-config. The M + that key combo (one-shot Hyper) is now M + Tab.
23. **Primary thumb keys (#9).** The three outer keys of each thumb row (outer thumb, middle thumb, and the lower-row inner key) are the primary thumb keys, because they are the easiest for me to reach; the inner thumb is the hardest. On every layer where the lower-row inner key was free and the inner thumb was used, the thumb keys moved one key outward. Base left: launcher/Media to the middle thumb, Esc/Num to the outer thumb, Backspace to the lower-row inner key, inner thumb empty. Symbol left: `_` to the middle thumb, `?` to the outer thumb, `\` to the lower-row inner key. Media right: mute to the middle thumb, play/pause to the outer thumb, Base to the key under M (so Media + Tab returns to Base). Other layers already used the lower-row inner key or had nothing on the inner thumb. Combos stay on the same physical keys, so Caps Lock is now Esc + Space and Cmd-Tab is Esc + B; Ctrl-Tab (V + …) and the Gaming toggle (B + …) moved from the lower-row inner key to the emptied inner thumb, so they don't delay Backspace, and V + G still turns Gaming off on that layer. Backspace's new key was added to the left home-row mods' hold-trigger keys, so home-row Shift + Backspace still gives Delete.
24. **Num drawing (#9).** The keypad keys are drawn without the "KP" prefix, the operators (+ − × ÷) and Enter are drawn as icons, and the edit shortcuts are drawn the way the Mac menus write them (⌘Z ⇧⌘Z ⌘X ⌘C ⌘V ⇧⌘V), since that is how I think of them.
25. **One 0 and one Enter on Num (#9).** TailorKey copied a real numpad: a second 0 under 1 (the wide 0 key) and a second Enter below the first (the tall Enter key). Only the thumb 0 and the Enter next to 3 are left.
26. **Coloured drawings (#9).** Each key's colour shows its group: gray for unmapped keys, then numbers (and the numpad's operators), F-keys, navigation, editing, modifiers, layer keys, media and lighting, Bluetooth and system, and mouse. Letters and symbols stay white. The groups are set as a `type` on each label in `keymap-drawer/config.yaml`, coloured by `svg_extra_style`.
27. **Backlight keys without Shift (#9).** Backlight brightness was one key with Shift for lower; it is now − on the index and + on the pinky around the screen brightness keys, and the backlight on/off key moved down to the home row. The `rgb_bri_m` mod-morph went.
28. **Num `=` ignores Shift (#9).** It uses the Symbol layer's Shift-less `=`, so it is drawn without `+`. The numpad's own `=` keycode was not used: ZMK lists it as unsupported on Windows and unknown on macOS.
29. **Drawings coloured like Getreuer's, drawn as keycaps (#9).** Symbol layer groups take Getreuer's colours (comparisons, arithmetic, brackets, , and .), and Num's operators share the arithmetic colour. keymap-drawer's `draw_key_sides` draws a keycap rim, close to the keyboard-layout-editor look of Getreuer's and Miryoku's drawings, while still being generated from the keymap. A CSS rule in the same file moves a key's shifted and tap legends down together so the pair is centred on the keycap top.
30. **Gaming: Shift on a thumb, Ctrl for G, one key back to Base (#9).** Shift moved from the pinky home key to the middle thumb, and Ctrl replaced G on the lower-row inner key, so the thumbs carry Space, Shift and Esc and the pinky key is empty. The right outer thumb (the right hand's home thumb) is `&to` Base, so leaving Gaming is one key and always lands on Base. The V + G combo that turned Gaming off went: with G now Ctrl, V + Ctrl could fire it in a game.
31. **Backspace back on the left home thumb (#9).** Change 23 moved it to the lower-row inner key, which was not asked for: Backspace always belongs on the left home thumb (the outer thumb). It swapped back with Esc (hold: Num), which now sits on the lower-row inner key. Caps Lock is Backspace + Space again and Cmd-Tab is Backspace + B. On Num, the home thumb now passes Backspace through.
32. **Text keys and Base symbols coloured (#9).** Tab and Backspace now share Space and Enter's pink as the text keys, so the layer keys moved to salmon; Base's symbols have their own slate colour so they stand apart from the letters.
33. **Numpad's non-number keys share one colour (#9).** On Num, − + × ÷ = . and Num Lock (and Enter, until 40) are all green, so the numbers stand out.
34. **Num held from the Backspace thumb (#9).** Holding Num moved from the Esc key (lower-row inner) to the left home thumb, which is easier to hold while the right hand types numbers. Backspace keeps Shift + Backspace = Delete through a hold-tap (`thumb_bspc`) whose tap is `&bspc_del`. Holding Backspace no longer repeats it: tap, then press and hold within 300 ms to repeat (quick-tap). Esc is now a plain key.
35. **Hyper held on Esc, right inner thumb empty (#9).** Hyper moved from the right inner thumb to a hold on Esc (`esc_hyper`, a balanced hold-tap pressing all four modifiers as real keys), so the right inner thumb, the hardest thumb key to reach, is empty. The tap-then-letter Hyper on the thumb went; the M + Tab combo still gives it.
36. **Combos cut to two (#9).** The F1–F12 combos went: a number and the key below it are pressed with the same finger, and the F-keys are on Num. M + Tab (one-shot Hyper) went because Hyper is held on Esc; , + ↑ (one-shot Meh) went unused; the Ctrl-Tab and Cmd-Tab switcher combos went because home-row Ctrl or Cmd + Tab does the same. Their behaviors (`hyper_key`, `hyper_sticky`, `meh_sticky`, `mod_tab_*`) were removed. Only Caps Lock and the Gaming toggle are left, drawn in a separate combo picture.
37. **No Prose, Autoshift or Gaming switches; BT clear all in the corner (#9).** The Media keys that switched to Prose (left lower-row inner) and Autoshift (left home thumb) went, and so did the B + left inner thumb combo that turned Gaming on, so those three layers are unreachable for now. Caps Lock is the only combo left. BT clear all moved from the left lower row to the right pinky corner, finishing the Bluetooth row; Principle 2 now allows a corner for a rarely used, destructive key.
38. **Base thumbs share one colour (#9).** In the drawings, every mapped thumb key on Base is pink, so the Launcher/Media thumb matches Backspace, Enter and Space instead of being salmon. Empty thumb keys stay gray.
39. **Base symbols bright orange (#9).** The slate colour was too close to the gray of unused keys, so Base's symbols are now a bright orange.
40. **No Enter on Num (#9).** The Enter next to 3 went: the right middle thumb is transparent on Num, so Base's Enter already works there. It sends Enter rather than the numpad's Enter, which macOS apps treat the same.
41. **Esc counts as a thumb key in the drawings (#9).** The lower-row inner key (4th from the inner end) is a thumb key, so on Base Esc is pink like the other thumb keys instead of modifier blue, matching Tab on the right.
42. **Function layer on the left, held from Tab; Num's left half emptied; no inner thumbs (#9).** The F-keys moved off Num to their own Function layer (with its own Hold and Lock flag layers), held from Tab, the right lower-row inner key (`thumb_v2_TKZ`: tap Tab, hold Function). They sit on the left hand like the Num's numbers, in reading order, with F10–F12 down the pinky column. Num lost everything on the left hand (navigation, ⌘Z/X/C/V shortcuts, Tab, Num Lock, F1–F5), so it is only the number pad; because its left middle thumb is no longer transparent, Media + Tab no longer leaves a locked Num, so tap Lock again instead. To try a three-thumb-key layout, the inner thumbs stay empty on every layer: Mouse's back button and left click on the inner thumbs went (both are also elsewhere on the layer). Gaming still has Esc on its left inner thumb; it can't be reached for now.
43. **F-key grid next to the pinky column (#9).** The 3×3 F1–F9 grid moved one column outward onto the ring, middle and index fingers, so it runs straight on from F10–F12 on the pinky column with no gap, the same shape as Miryoku's function layer. The inner index column is now empty.
44. **F10–F12 on the inner index column (#9).** They moved from the pinky column to the inner index column, so they read straight on from F9, F6 and F3 and the weak pinky is free. The pinky column of Function is now empty.
45. **Mouse: no duplicate pointer or scroll keys (#9).** Keys that move the pointer or scroll do their job on their own, so a second copy adds nothing; the right hand's copies (scroll ↑ ↓ under the index finger, scroll ← → and pointer ↑ on the bottom row, pointer ← ↓ → on the lower row) and the left inner-column scroll ↑ ↓ went. The left hand keeps one of each, since the right hand is usually on the pointer touchpad. Speed keys and clicks stay on both hands: they're used together with a touchpad, so whichever hand is free must reach them.
46. **Mouse slimmed down (#9).** The pointer-move keys, cut/copy/paste and back/forward went, and so did the right hand's clicks (left click on the pinky, right click on the pinky and outer thumb), leaving the clicks on the left thumbs. The right hand's sticky modifiers moved from the top row to the home row in Base's home-row-mod order (Shift Cmd Opt Ctrl on J K L ;), and its speed keys moved to the bottom row so Slow, Warp and Fast mirror the left hand's by finger.
47. **Mouse is left-hand only (#9).** The sticky modifiers moved from the right home row to the left (Ctrl Opt Cmd Shift on A S D F, Base's order), and the right hand's Slow, Warp and Fast went, so the right hand only works the pointer touchpad. Scroll ↑ moved from A to Q to make room for Ctrl, keeping scroll ↑ ↓ as a pair on the pinky column.
48. **Vim-style scroll on Mouse (#9).** Scroll moved to the left top row like Vim's `hjkl` mirrored, one row up because the home row holds the sticky modifiers: R down (index, like `j`), E up (middle, like `k`), W left and T right. Left and right stay on their own sides rather than mirroring exactly (an exact mirror would put left on T and right on W). Q and Z, the old scroll ↑ ↓ keys, are empty.
49. **Dictation on Media; the held thumb drawn the same everywhere (#9).** A dictation key went on Media's home-row inner key (the index finger's inner reach, Y's column), and backlight on/off moved up one to the top row above it. The key taps Right Cmd twice, for macOS's "Press Right Command Key Twice" dictation shortcut: ZMK's Voice Command key isn't known to work on macOS, and Apple's 🎤 key uses an Apple-only code. Media's held left middle thumb is now transparent like the held key on the other layers (it was empty), and the drawings colour the held key red on every layer, so each picture shows which thumb you're holding.
50. **Bottom-edge words only for holds (#9).** In the drawings, the word on a key's bottom edge used to mean either what holding does (Num under Backspace) or an explanation (sticky, scroll, speed, on/off, dictate, toggle). Now it only means what holding does: explanations moved onto the key itself (Sticky Ctrl, Scroll ↑, Slow speed, Light on/off), dictation's word went (the microphone says it), "toggle" went from Base and Prose (they switch layers, they don't toggle), and Autoshift's "shifted" became Shift. Drawing only; the firmware is unchanged.
51. **Num: = next to 3, 0 under 1, ÷ × on the thumbs (#9).** = moved from the pinky column to the ring column next to 3, under − and +. 0 moved one key right from the outer thumb to the lower-row inner key under M, so 0 and . sit side by side under 2 and 3 (the key under M is in 2's column). ÷ and × moved from the pinky column to the right middle and outer thumbs (in a numpad's / * order), which empties the pinky column. Num no longer passes Enter through on the middle thumb.
52. **No number row on Base (#9).** The number row's 1–0 went, so Base is all within a row of the home row. Digits are on Num (hold Backspace), and their Shift symbols ! @ # $ % ^ & * ( ) are already on Symbol. Gaming keeps its number row, and Prose and Autoshift (unreachable for now) still have theirs.
53. **Modifiers on Num's left hand (#9).** Ctrl Opt Cmd Shift went on A S D F, in Base's home-row-mod order, as plain modifiers held while you hold Backspace (as on Media), so numbers can be typed with a modifier.
54. **Media and Num; Hyper on V; Nav on Esc; no lower-row arrows (#9).** Magic was renamed Media and Keypad was renamed Num, in the keymap and the drawings. Hyper moved from holding Esc to holding V (left index, bottom row), with the left index home-row mod's timing so fast typing doesn't trigger it, but without the opposite-hand rule, so Hyper + A S D F still work; Hyper + V (Vicinae's clipboard history) can't be typed any more. Esc's hold is now a new Nav layer (with Hold and Lock flag layers, like Function): Vim-style arrows on H J K L and Ctrl Opt Cmd Shift on A S D F. The four lower-row arrow keys on Base went; the arrows are only on Nav now.
55. **Getreuer's QMK keymap added as a source (#9).** Asked whether his Sentence Case (capitalize after `.` `?` `!` and a space) can be done in ZMK. There's a ready-made ZMK module, zmk-sentence-case; findings are in Techniques, Getreuer's keymap features. Not added to the firmware yet.
56. **Typing is now Prose, with Sentence Case (#9).** The Typing layer was renamed Prose. Its Space (still hold: Symbol) is Sentence Case's `&sentence_space`, from the zmk-sentence-case ZMK module, now a flake input built into both halves: after `.` `?` or `!`, the next letter is capitalized. Only Prose has it, so Base's Space never shifts anything in code or editors. Nothing switches to Prose yet.
57. **Num on the home columns (#9).** The number pad moved one column outward so 4 5 6 sit on J K L, where the right fingers rest, with − + = on the pinky column and 0 . on the lower row under 2 and 3. The inner index column and the lower-row key under M (where 0 was) are empty now.
58. **Num: 0 under 1, . left of 1 (#9).** 0 moved from under 2 to under 1, back on the lower-row inner key under M (a thumb key), and . moved from under 3 to the left of 1, on N's key.
59. **Num: Enter and Space back; ÷ × on the inner index (#9).** The right middle and outer thumbs are transparent again, so Enter and Space work while holding Num, and ÷ × moved from them to Y and H on the inner index column, above . on N.
60. **Num: ( and ) on Shift + 4 and 5 (#9).** 4 and 5 are mod-morphs: plain they type 4 and 5, with Shift ( and ). They're also on Symbol (under the right index and middle fingers), but having them on Num lets you type a whole calculation in the launcher's calculator while Num is locked, without switching layers.
61. **Gaming: no number row; GamingNum grid (#9).** Gaming's number row (1–5) went. Holding the key left of Z (the pinky; every Gaming thumb key is taken) turns on GamingNum, a 3×3 grid of 1–9 on W E R / S D F / X C V running down each column: W 1, S 2, X 3, E 4, D 5, C 6, R 7, F 8, V 9. It's a separate held key rather than Shift, so Shift + W (sprint) still works. GamingNum is a plain held layer with no lock.
62. **Gaming: Esc where Tab was, Tab one row down (#9).** Esc moved from the left inner thumb to the top-row key left of Q, and Tab moved from there to the key left of A, so Gaming no longer uses the inner thumb (that open question is closed).
63. **Number row and corner pinky keys empty everywhere (#9).** The number row and the bottom corner pinky keys are now empty (gray in the drawings) on every layer except Gaming: Prose no longer passes them through, and Autoshift lost its number row. Kept on purpose: Media's BT clear all on the right pinky corner (Principle 2's exception).
64. **Gaming: 1–5 back on the number row; no GamingNum (#9).** The GamingNum layer and its pinky hold (left of Z) went, and 1–5 are back on Gaming's number row for now. The drawing shows them without their Shift symbols.
65. **Principle: hold with one hand, reach up with the other (#9).** Added Principle 11, from Miryoku: a thumb hold shouldn't be combined with taps above the home row on the same hand, if avoidable. Documentation only; Symbol's right top row breaks it and is an open question.
66. **Function from Num + V; ( ) on 7 and 8; Tab plain (#9).** Function moved from holding Tab to holding V while on Num, with the F-keys on the right hand over Num's numbers (F1 on 1 and so on) and F10–F12 on the pinky column after F9, F6, F3. That follows Principle 11: the left hand holds both keys and the right hand taps. Tab is a plain Tab now. Shift + ( ) moved from Num's 4 and 5 to 7 and 8, because Shift + 4 and 5 broke Cmd + Shift + 4 and 5, the macOS screenshot shortcuts.
67. **Principle: chords stay flat (#9).** Added Principle 12: chords span at most 3 rows, and the fingers in a multi-finger chord are all on one row. Documentation only; Function on V and Hyper on V break it and are open questions.
68. **Function and Hyper keep Principle 12 by convention (#9).** Shortcuts that combine an F-key with a modifier will be remapped in the apps, so Function on V is used without Num's modifiers. Hyper shortcuts always use a right-hand key for the app, so Hyper on V never needs a second left-hand finger. Vicinae still has Hyper + A, D, F, S and V, which need moving to right-hand keys in home-manager-config.
69. **Symbol split; Num on the launcher; Media mirrored onto Tab (#9).** Symbol became SymbolL (Getreuer's left half on the left hand, held by Space) and SymbolR (his right half on the right hand, held by Backspace), each with modifiers on the other hand and its own lock, so every symbol is typed with the hand opposite the held thumb (Principle 11). Num moved from Backspace to the launcher key (left middle thumb). Media moved from the launcher to Tab and was mirrored onto the left hand, every key keeping its finger; BT clear all moved to the left pinky corner and Base to the left lower-row inner key.
70. **SymbolR off the inner index column (#9).** You asked for the right-hand symbols to stay on the home columns or the thumbs. Getreuer's inner-index-column symbols moved: ^ to the empty pinky top key, # to the lower-row inner key and @ to the middle thumb, so Enter no longer shows through on SymbolR.
71. **Media reads left to right (#9).** Mirroring Media onto the left hand had reversed it (Next, Vol +, Vol −, Prev from pinky to index). Now every pair goes left to decrease or go back, right to increase or go forward: Prev, Vol −, Vol +, Next on the home row and Light −, Bright −, Bright +, Light + on the top row.
72. **: on SymbolR's home thumb (#9).** : moved from the index's bottom key to the right home thumb (Space on Base), which leaves that bottom key empty and Space no longer showing through on SymbolR.
73. **Principle: no same-finger vertical combos (#9).** Added Principle 13: no combos on two vertically adjacent keys pressed with the same finger, because they double the force needed to press. Documentation only; the keymap has none.
74. **Backlight keys removed (#9).** Media's backlight on/off, − and + keys went: they aren't needed for touch typing. The backlight is off at power-on, so it stays off, unless a lighting state saved on the keyboard turns it on (then reset the keyboard's settings).
75. **Caps Word instead of Caps Lock (#9).** Backspace + Space now turns on Caps Word (ZMK's `&caps_word`): letters are capitals until a key that isn't a letter, digit, _, Backspace or Delete, such as Space or -. That covers constants like MAX_SIZE without having to switch Caps Lock off again. There's no Caps Lock key any more.
76. **Layer lock lights (#9).** Locking a layer turns the whole board's lights on and unlocking turns them off (`lock_on` / `lock_off` macros: the lock toggle plus RGB on or off; Media's Base key turns them off too). You wanted only the inner index home keys (G and H) lit, but the Go60's firmware can only light the whole board; the Firmware settings section notes to change it if per-key lighting becomes possible.
77. **A colour per locked layer (#9).** The lock lights now show which layer is locked: SymbolL red, SymbolR orange, Num yellow, Nav green, Mouse blue, Function purple, all at the lowest brightness. The lock key passes the colour to `lock_on`.
78. **Autoshift removed (#9).** Nothing switched to the Autoshift layer since 37, so the layer, its three helper behaviours and its drawing labels went, and the layers after it moved down one number. Prose and Gaming stay for later.
79. **Right click on Nav (#9).** A context-menu key went on Nav's ; (right pinky home), next to the arrows. macOS has no context-menu key, so it's a mouse right click, which opens the menu at the mouse pointer.
80. **Nav's right click on the right home thumb (#9).** Moved from ; to the right home thumb (Space on Base), for now.
81. **Unused code labelled (#9).** Everything in the config that nothing uses is marked `UNUSED (to remove after testing)` (keymap and keymap-drawer config), and Prose and Gaming are marked `UNREACHABLE`. Nothing was removed yet: you're testing the build first.
82. **Media's Base key removed (#9).** It could only be reached from Base (and Prose, which nothing switches to): every locked layer covers Tab, so Media can't be held from one. The lock key already unlocks, so the Base key did nothing useful. Gaming keeps its own way back to Base.
83. **Principle: build it yourself (#9).** Added Principle 14: building the layout yourself makes it easier to learn, because you remember why each key was placed where it is. Documentation only.
84. **Comma leader noted, not implemented (#9).** Getreuer's comma leader (Super Leader) is in the Techniques table as a potential feature. You decided against it for now because comma-delimited alphanumeric data, where a comma is followed directly by a letter or digit, could set off sequences.
85. **Symbol layer principles; ../ and ./ on SymbolR; no , or . on SymbolR (#9).** Added Principles 15–18 from Getreuer's symbol layer design principles (inward rolls for common bigrams, outward for rare ones, grouped bracket pairs, no double taps on the pinkies), and listed what the symbol layers are tuned for (Nix, Nushell, Markdown, Helix, then Python and F#). , and . left SymbolR because Base has them one key below the home row, and their keys now type `../` and `./` as one key each. Their mod-morphs (`ns_comma`, `ns_dot`) are labelled unused.
86. **$ on a thumb, ' below ( on SymbolR; TUI keybindings (#9).** From the suggestions in 85: $ and @ swapped, so $ (used throughout Nushell and Nix, as in Nushell's `($`) is on the right middle thumb and @ on the ring top key; ' moved from the pinky's bottom key to the index's, below (, so Nix's `''` is no longer a pinky double tap. The symbol layers are now also tuned for common TUI keybindings, where `?` opens help or a command palette; with its use when prompting AI agents, that's why `?` keeps its thumb key instead of swapping with `` ` ``.
87. **Symbols next to a space moved to SymbolR; ` off the pinky (#9).** `` ` `` and `%` swapped on SymbolL, so the three backticks of a Markdown code block are typed with the index finger. `=` (usually written with a space each side) swapped with `'`, and `|` (Nushell's ` | ` pipes) with `@`, so both are on SymbolR, held by the left thumb instead of the Space thumb. Added Principle 19 on why. Space still doesn't pass through on SymbolR: `:` keeps the right home thumb, as you chose.
88. **Keylogger idea noted (#9).** Added a Possible future improvements section: measure symbol frequency with a keylogger and put the most frequent symbols on the easiest keys. Documentation only.
89. **No symbol counts from files (#9).** Symbol frequencies counted from code files were dropped as a basis, and their figures removed from this file: most code is AI-generated now, so the symbols in it weren't typed, whether in these repos or in general. The layout stays as it is; the reasons that remain come from the languages' syntax (Nushell's `($` and pipes, Nix's `''` strings and `x = y`, Markdown's code blocks). Collecting actual usage data, with a keylogger, is the priority (Possible future improvements).
90. **Review of #9: starting point, one-shot Hyper, scroll above Nav, three thumb keys (#9).** From your review comments: the Starting point note now says TailorKey was only the starting point and the layout has moved toward smaller layouts like Miryoku. The left middle thumb's tap is a one-shot Hyper instead of the launcher (it still holds Num), so Hyper works with left-hand letters such as Vicinae's Hyper + A, D, F, S and V; the launcher is opened with Cmd + Space (hold D, tap Space). Mouse's scroll keys moved from the left top row to the right top row, directly above Nav's arrows (Y ← U ↓ I ↑ O →); this goes against Principle 11 when Mouse is held from Enter. Using only three thumb keys per hand is now a design choice, not a trial: the innermost one is uncomfortable to reach. And the keymap's "generated by the Go60 layout editor" header went, since the file is now written by hand and by AI, not by the editor.
91. **No Hyper on V; scroll on Nav; touchpads turn on Mouse directly (#9).** The V hold for Hyper went, since the one-shot Hyper on the left middle thumb covers every letter; V is a plain V. The scroll keys moved from Mouse's right top row to Nav's (Y ← U ↓ I ↑ O →, directly above the arrows), where nothing was mapped, so they're held with the other hand (Esc) and Principle 11 holds again. The touchpads now turn on the Mouse layer itself instead of the MouseHold flag layer, so KeyPeek can tell a touch from holding Enter and show the overlay only for the hold (see the KeyPeek settings in the home-manager module, PR #7).
92. **Num's operators drawn as plain characters; scroll below Nav's arrows; dictation above Next (#9).** Num's - + * / were drawn as icons (− + × ÷), a different size from the numbers; they're now the plain characters. Nav's scroll keys moved from the top row (Y U I O) to the bottom row, directly below the arrows (N ← M ↓ , ↑ . →). Media's dictation key moved from the inner index home key (G) to the top row above the index home key (R), next to screen brightness.
93. **Principle 21; fast scroll and Homerow on Nav (#9).** Added Principle 21: group by concept, but don't let a group own a layer. On Nav, Shift + a scroll key scrolls 3x faster (a mod-morph and macro that hide Shift from the Mac, since macOS turns Shift + scroll sideways); the scroll keys replace Homerow's scroll mode (Cmd + Shift + J). U on Nav sends Cmd + Shift + Space for Homerow's click labels: on the right hand, held from the left thumb (Principle 11). Noted why there's no Page Up/Down (fast smooth scrolling instead) or Home/End (Vimium's g / G, or Cmd + arrows).
94. **Homerow on F16 (#9).** Nav's Homerow key sends F16 instead of Cmd + Shift + Space, and Homerow's click-labels shortcut is set to F16 in home-manager-config. F16 isn't on the Mac's keyboard and nothing else uses it, so it can't clash with an app's shortcut.
95. **Homerow scroll mode on Nav (#9).** I on Nav sends F17, Homerow's scroll-mode shortcut (set in home-manager-config), next to the click-labels key on U. Scroll mode's Tab switches between the scrollable panes in the active window, which Nav's scroll keys can't do; while it's on, Homerow's keys work on Base. Nav's scroll keys stay for everyday scrolling.
96. **Drawing: long labels shrink to fit (#9).** Labels wider than 5 characters are drawn smaller so they stay inside the key (keymap-drawer's `shrink_wide_legends`, lowered from its default of 7). Before, 6- and 7-letter words like Scroll and Homerow spilled over the key edges. Drawing only; the keymap is unchanged.
97. **Drawing: Function's keys labelled Fn (#9).** Num's key that holds Function (V) and Function's lock key are drawn as "Fn" instead of "Function", which only fit at a small size. Drawing only; the layer is still named Function in the keymap.
98. **Principle 22: keep chords that are already memorized (#9).** Documentation only. It's why there are no dedicated undo, cut, copy, paste or screenshot keys.
99. **`z ~/` on SymbolR (#9).** SymbolR's bottom-row pinky key (Base's `/`), which was empty, types `z ~/` in one tap, next to `../` and `./`: zoxide's `z` command, starting a path from the home directory.
100. **Layers renumbered so KeyPeek matches the lock colours (#9).** SymbolL, SymbolR, Num, Nav and Mouse are now layers 2–6, the ones KeyPeek can colour separately, so the overlay uses the same colours as the lock lights. Function shares Mouse's blue (KeyPeek has no seventh colour; you chose this over removing Prose or giving Mouse Function's colour). The keys didn't change. Two side effects: Gaming is now above Mouse, so a touchpad touch no longer puts Mouse's sticky modifiers on WASD while gaming; and Mouse is now above Nav and SymbolR, so for 250 ms after a touchpad touch, Mouse's unmapped keys block Nav's and SymbolR's keys (as they already did SymbolL's and Num's).
101. **Mouse never blocks; a key press ends a touch's Mouse layer (#9).** Mouse's unused keys are transparent instead of blocking, so the layers under it (Base, SymbolL, SymbolR, Num, Nav) come through. And the Mouse layer a touchpad touch turns on now goes off as soon as any key other than Mouse's own is pressed, instead of staying for 250 ms, so a layer hold or a letter right after a touch acts on the right layer (ZMK's temp-layer `excluded-positions`).
102. **Sticky modifiers keep Mouse on; touchpad fix (#9).** Tapping a sticky modifier on Mouse now keeps Mouse on until a click or a key Mouse doesn't use (a sticky flag layer, MouseStick), and the modifiers last until then too (5 s at most; first 30 s, lowered in 103) instead of 1 s. Clicks tap F24 afterwards to end both. Also fixed a bug from change 91: the touchpads turned on Mouse directly, but ZMK's conditional layers switch off a then-layer whose if-layers are all off, so the touchpad's Mouse layer went straight off again. Touches now turn on a MouseTouch flag layer, which turns on Mouse the way Enter's hold does. KeyPeek hides MouseTouch and MouseStick, so neither shows the overlay.
103. **Mouse's sticky lock lasts 5 s at most (#9).** The safety limit on Mouse's sticky modifiers and MouseStick lock went from 30 s to 5 s: long enough to reach the touchpad and click, short enough that a forgotten modifier doesn't hang around.
104. **Bigger Bluetooth packets for KeyPeek.** KeyPeek stopped connecting over Bluetooth after #9 (protocol error: the keyboard did not respond). It reads the whole keymap in one request and gives up after 3 s, and with 27 layers (12 before) the keymap no longer fit in that time with ZMK's default packet size. The Bluetooth data length and MTU are now 251 and 247 instead of 69 and 65, about 3.6 times as much per packet. Untested at the time of writing.

## Open questions

- Symbol layer, left as they are: `};` and `);` are outward rolls, but making them inward would mean swapping `(` `)` or `{` `}`, which breaks the bracket grouping (Principle 17). Pairs that cross the two layers, like `="` and `:/`, need a thumb change and can't be fixed without merging the layers back.
- How should Prose be switched on? Nothing switches to it yet, so its Sentence Case can't be used.

## Possible future improvements

- **Measure symbol use with a keylogger.** The symbol layers are placed from the syntax of the languages and tools I use (Principles 15–19), not from measured use: counting symbols in code doesn't work, because most code is AI-generated now and its symbols were never typed. Collecting actual usage data matters most: what I type in shells, Helix, TUIs and prompts to AI agents. Gathering real symbol frequency data with a keylogger, then putting the most frequent symbols on the easiest keys (home row, primary thumbs, strong fingers), would ground the layout in how I actually type. To keep it private, count only symbol keys (or key positions per layer) rather than recording text, so passwords and messages are never stored. (88)

## External references

Sources pointed to while designing the layout:

- [TailorKey](https://sites.google.com/view/tailorkey/tailorkey?authuser=0): the starting layout, and its [training tools](https://sites.google.com/view/keyboards/learn)
- [KeyPeek](https://github.com/srwi/keypeek): on-screen layer overlay
- [Designing a symbol layer](https://getreuer.info/posts/keyboards/symbol-layer/index.html#some-existing-designs) by Pascal Getreuer: the Symbol layer
- Sunaku's home-row mods (asked about in comparison with TailorKey's): [Home row mods](https://sunaku.github.io/home-row-mods.html)
- Pascal Getreuer, [Home row mods are hard to use](https://getreuer.info/posts/keyboards/hrms-are-hard/index.html): Techniques, Home-row mods
- Alan Reiser, [Hands Down](https://sites.google.com/alanreiser.com/handsdown): Techniques, both tables (home page only; the layout pages aren't covered)
- Pascal Getreuer, [QMK keymap](https://github.com/getreuer/qmk-keymap#my-keymap) and [Sentence Case](https://getreuer.info/posts/keyboards/sentence-case/index.html): Techniques, Getreuer's keymap features
- [Miryoku media layer](https://github.com/manna-harbour/miryoku/tree/master/docs/reference#media) by Manna Harbour: the Media layer's right hand
- [Miryoku function layer](https://github.com/manna-harbour/miryoku/tree/master/docs/reference) by Manna Harbour: the Function layer's 3×3 F-key grid on the ring, middle and index fingers (Miryoku puts F10–F12 on the pinky column; here they're on the inner index column)
- [Miryoku layer drawings](https://github.com/manna-harbour/miryoku/tree/master/data/layers): hand-made in [keyboard-layout-editor](http://www.keyboard-layout-editor.com/) (`miryoku-kle-*.json`); Getreuer's look the same. The keycap style here imitates them
- [MoErgo layout editor](https://my.moergo.com/): where the TailorKey export came from
