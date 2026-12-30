{
  description = "MoErgo Go60 keyboard: ZMK firmware config and the tools to manage it";

  # No nixpkgs input: the firmware uses the nixpkgs MoErgo's build pins, and the Home Manager module uses the importing config's pkgs.
  inputs = {
    # MoErgo's ZMK fork: has the Go60 board and the Nix firmware build. Pinned to a release tag; MoErgo's layout editor builds from the same releases.
    moergo-zmk = {
      url = "git+https://github.com/moergo-sc/zmk?ref=refs/tags/v26.09&shallow=1";
      flake = false;
    };

    # ZMK modules for KeyPeek's live layer overlay
    zmk-raw-hid = {
      url = "git+https://github.com/zzeneg/zmk-raw-hid?shallow=1";
      flake = false;
    };
    zmk-keypeek-layer-notifier = {
      url = "git+https://github.com/srwi/zmk-keypeek-layer-notifier?shallow=1";
      flake = false;
    };

    # ZMK module for Sentence Case on the Prose layer's Space: capitalizes the first letter after . ? ! and a space. See https://github.com/rafaelromao/zmk-sentence-case
    zmk-sentence-case = {
      url = "git+https://github.com/rafaelromao/zmk-sentence-case?shallow=1";
      flake = false;
    };
  };

  outputs =
    { self, ... }@inputs:
    let
      forAllSystems = f: builtins.listToAttrs (map (system: { name = system; value = f system; }) [ "aarch64-darwin" "x86_64-linux" ]);
    in
    {
      packages = forAllSystems (system: {
        firmware = import ./nix/firmware.nix { inherit inputs system; };
        default = self.packages.${system}.firmware;
      });

      # Everything for managing the keyboard from Home Manager: import this one module
      homeManagerModules.default = import ./nix/home-module.nix;
    };
}
