# Home Manager module with everything for managing the Go60 config: KeyPeek, keymap-drawer and the `kb` command.
{ config, lib, pkgs, ... }:

let
  cfg = config.keyboard;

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
  options.keyboard.configDir = lib.mkOption {
    type = lib.types.str;
    default = "${config.home.homeDirectory}/userdata/config/keyboard";
    description = "Local checkout of the keyboard repo, which `kb` builds from and writes to.";
  };

  config.home.packages = [
    (pkgs.callPackage ./keypeek.nix { }) # On-screen overlay of the active layers, and a keymap editor that changes the keyboard directly
    pkgs.keymap-drawer # Draws the keymap's layers as an SVG (`keymap`; `kb draw` runs it)
    kb # Build, flash and draw this config
  ];
}
