# Home Manager module with everything for managing the Go60 config: KeyPeek, keymap-drawer and the `kb` command.
{ config, lib, pkgs, ... }:

let
  cfg = config.keyboard;

  keypeek = pkgs.callPackage ./keypeek.nix { };
  keypeekApp = "${keypeek}/Applications/KeyPeek.app";

  # `kb` works on the local checkout, so changes can be built and flashed before they're committed or pushed
  # keymap-drawer is called by store path, not added to PATH with a wrapper, so `kb --help` shows `kb`
  kb = pkgs.writers.writeNuBin "kb" (
    builtins.replaceStrings
      [ "@configDir@" "@keymap@" ]
      [ cfg.configDir (lib.getExe pkgs.keymap-drawer) ]
      (builtins.readFile ./kb.nu)
  );
in
{
  options.keyboard = {
    configDir = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/userdata/config/keyboard";
      description = "Local checkout of the keyboard repo, which `kb` builds from and writes to.";
    };

    keypeek = {
      startAtLogin = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Open KeyPeek when you log in.";
      };

      settings = lib.mkOption {
        type = with lib.types; attrsOf (oneOf [ str int bool float ]);
        default = {
          position = "Center"; # Center, Top, Bottom, Top Left, Top Right, Bottom Left or Bottom Right
          margin = 45; # "Distance from screen edge", in pixels; Center ignores it, it's kept for the other positions
          size = 75; # "Key unit size", in pixels. The Go60 is 6.5 keys tall, so 75 makes the overlay about 490 px tall: half the height of a 982 px tall screen (14" MacBook Pro at its default scaling). For half of another screen: its height in points / 13.
          timeout = 0; # ms the overlay stays up after the layer is let go (KeyPeek's default 2000 shows Base for 2 s); 0 hides it at once
          activation_delay = 250; # ms a layer must be held before the overlay shows, so quick taps on a layer don't flash it
          visible_layers = "0xf9fffc3f"; # Bitmask of layers that may show the overlay (bit i = layer i): every layer except Mouse (6), MouseSlow, MouseFast and MouseWarp (7-9), MouseTouch (25, turned on by a touchpad touch) and MouseStick (26, kept on by Mouse's sticky modifiers), so the touchpad's Mouse layer shows nothing, while holding Enter (the MouseHold flag layer, 21, which turns Mouse on) or locking Mouse still shows it. Update it if go60.keymap's layer numbers change.
          # Key colours as "r,g,b,a", one per layer: 0-5 are layers 0-5, and 6 is every layer from 6 up. Opacity (a, 0-255) is 150 (about 60%), lowered from KeyPeek's 239 so what's under the overlay shows through. Layers 2-6 use the colours of go60.keymap's layer lock lights (same hue, toned down to 60% saturation and 65% brightness so the white labels stay readable), so the overlay and the lights agree. Labels (font_color) stay solid white. These follow go60.keymap's layer numbers, so update them if those change.
          layer_color_0 = "83,83,83,150"; # Base: KeyPeek's default grey
          layer_color_1 = "80,140,115,150"; # Prose: KeyPeek's default green
          layer_color_2 = "166,66,66,150"; # SymbolL: red
          layer_color_3 = "166,116,66,150"; # SymbolR: orange
          layer_color_4 = "166,166,66,150"; # Num: yellow
          layer_color_5 = "66,166,66,150"; # Nav: green
          layer_color_6 = "66,66,166,150"; # Mouse: blue. Also every later layer (Function, Media, Gaming): KeyPeek has no more colours
        };
        description = ''
          KeyPeek settings, written into the [settings] section of its settings.ini on each switch. Only these keys are set: anything else changed in KeyPeek's Settings window is kept. The names are the keys KeyPeek writes to the file (`cat ~/Library/Application\ Support/dev.srwi.KeyPeek/settings.ini`).
        '';
      };
    };
  };

  config = {
    home.packages = [
      keypeek # On-screen overlay of the active layers, and a keymap editor that changes the keyboard directly
      pkgs.keymap-drawer # Draws the keymap's layers as an SVG (`keymap`; `kb draw` runs it)
      kb # Build, flash and draw this config
    ];

    # `open` starts it as a normal app (it stays running in the menu bar), so launchd only has to run it once at login
    launchd.agents.keypeek = lib.mkIf cfg.keypeek.startAtLogin {
      enable = true;
      config = {
        ProgramArguments = [ "/usr/bin/open" "-a" keypeekApp ];
        RunAtLoad = true;
      };
    };

    # Not a home.file link: KeyPeek saves the whole file whenever a setting is changed in its window, which a read-only link would make fail
    home.activation.keypeekSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] (
      let
        crudini = lib.getExe pkgs.crudini;
        set = key: value: ''run ${crudini} --ini-options=nospace --set "$ini" settings ${lib.escapeShellArg key} ${lib.escapeShellArg (toString value)}'';
      in
      ''
        ini="$HOME/Library/Application Support/dev.srwi.KeyPeek/settings.ini"
        run mkdir -p "$(dirname "$ini")"
        before="$(cat "$ini" 2>/dev/null || true)"
        ${lib.concatStringsSep "\n" (lib.mapAttrsToList set cfg.keypeek.settings)}

        # KeyPeek reads the file only at launch, and would save its old settings back over it on the next change, so restart it if it's running and something changed
        if [ "$before" != "$(cat "$ini")" ] && /usr/bin/pgrep -x keypeek >/dev/null; then
          run /usr/bin/pkill -x keypeek || true
          run /bin/sleep 1
          run /usr/bin/open -a ${keypeekApp}
        fi
      ''
    );
  };
}
