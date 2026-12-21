{ stdenvNoCC, appimageTools, fetchurl, copyDesktopItems }: stdenvNoCC.mkDerivation rec {
  name = "FlClash";
  src = appimageTools.wrapType2 (
    finalAttrs: {
      pname = name;
      version = "0.9.7";
      src = fetchurl {
        url = "https://github.com/concord-net/FlClash/releases/download/v${finalAttrs.version}/FlClash-${finalAttrs.version}-linux-amd64.AppImage";
        hash = "sha256-0a67eK1QSEOc1qfbHL59s70cRy830ueSuNQ2ktslcRs=";
      };
      extraPkgs = pkgs: [ pkgs.libepoxy ];
      extraInstallCommands = ''substitute ${finalAttrs.contents}/FlClash.desktop $out/FlClash.desktop --replace-fail "Exec=LD_LIBRARY_PATH=usr/lib FlClash" "Exec=$out/bin/FlClash" --replace-fail "Icon=FlClash" "Icon=${finalAttrs.contents}/FlClash.png"'';
    }
  );
  nativeBuildInputs = [ copyDesktopItems ];
  desktopItems = [ "${src}/FlClash.desktop" ];
  postInstall = ''
    mkdir -p $out/etc/xdg/autostart
    substitute ${src}/FlClash.desktop $out/etc/xdg/autostart/FlClash.desktop --replace-fail " %u" "" --replace-fail "StartupNotify=true" "StartupNotify=false"
  '';
}