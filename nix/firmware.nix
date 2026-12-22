# Builds the Go60 firmware with MoErgo's ZMK fork: both halves, joined into one go60.uf2 that flashes either half.
{ inputs, system }:

let
  zmk = inputs.moergo-zmk;

  # MoErgo's build uses its own pinned nixpkgs. The system is passed in because flakes can't read the current one.
  firmware = import "${zmk}/default.nix" {
    pkgs = import "${zmk}/nix/pinned-nixpkgs.nix" { inherit system; };
  };

  half = board: extra: firmware.zmk.override ({
    inherit board;
    keymap = ../go60/go60.keymap;
    kconfig = ../go60/go60.conf;
  } // extra);

  # Sentence Case (&sentence_space) on both halves: the keymap, which uses it, is built into each half, though only the left half runs it
  sentenceCase = "${inputs.zmk-sentence-case}";

  # KeyPeek's live layer overlay: raw HID plus KeyPeek's layer notifier, on the left half only, since it's the half connected to the computer. See https://github.com/srwi/keypeek#zmk
  keypeek = {
    shield = "raw_hid_adapter";
    snippets = [ "studio-rpc-usb-uart" ];
    extraModules = [ "${inputs.zmk-raw-hid}" "${inputs.zmk-keypeek-layer-notifier}" sentenceCase ];
  };

  left = half "go60_lh" keypeek;
  right = half "go60_rh" { extraModules = [ sentenceCase ]; };
in
firmware.combine_uf2 left right "go60"
