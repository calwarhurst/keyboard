# On-screen overlay of the active keyboard layers (QMK, Vial, ZMK), with a keymap editor. Prebuilt macOS app from the GitHub release; not in nixpkgs.
{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

stdenvNoCC.mkDerivation rec {
  pname = "keypeek";
  version = "0.11.1";

  # Release tags have no "v" prefix, but the asset names do
  src = fetchurl {
    url = "https://github.com/srwi/keypeek/releases/download/${version}/keypeek-v${version}-macos-arm64.zip";
    hash = "sha256-w6DJ2sIVrXy2RWYqKYOLDDqYxRZUQk38FhopKit6K48=";
  };

  nativeBuildInputs = [ unzip ];
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications $out/bin
    cp -R KeyPeek.app $out/Applications/
    ln -s $out/Applications/KeyPeek.app/Contents/MacOS/keypeek $out/bin/keypeek
    runHook postInstall
  '';

  meta = with lib; {
    description = "Real-time layer overlay and keymap editor for QMK, Vial and ZMK keyboards";
    homepage = "https://github.com/srwi/keypeek";
    license = licenses.gpl3Only;
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
    mainProgram = "keypeek";
  };
}
