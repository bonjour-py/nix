{ stdenvNoCC, appimageTools, fetchurl, copyDesktopItems }: stdenvNoCC.mkDerivation rec {
  name = "FlClash";
  src = appimageTools.wrapType2 (
    finalAttrs: {
      pname = name;
      version = "0.9.5";
      src = fetchurl {
        url = "https://github.com/chen08209/FlClash/releases/download/v${finalAttrs.version}/FlClash-${finalAttrs.version}-linux-amd64.AppImage";
        hash = "sha256-rqHEt2RrMUlRI2k0foCr0afwXhpzQNE3UKSYQSWnie8=";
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