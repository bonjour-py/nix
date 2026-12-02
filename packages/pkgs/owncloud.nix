{ stdenvNoCC, appimageTools, fetchurl, copyDesktopItems, makeDesktopItem }: stdenvNoCC.mkDerivation rec {
  name = "OwnCloud";
  src = appimageTools.wrapType2 (
    finalAttrs: {
      pname = name;
      version = "7.1.0";
      src = fetchurl {
        url = "https://download.owncloud.com/desktop/ownCloud/stable/7.1/linux-appimage/ownCloud-${finalAttrs.version}.19041-x86_64.AppImage";
        hash = "sha256-aCeCR0nobEx2Zvr8JDJpPYH2ZjGZjFH2Nid2vdikcM4=";
      };
      extraInstallCommands = ''substitute ${finalAttrs.contents}/owncloud.desktop $out/OwnCloud.desktop --replace-fail "Exec=owncloud" "Exec=$out/bin/OwnCloud" --replace-fail "Icon=owncloud" "Icon=${finalAttrs.contents}/owncloud.png"'';
    }
  );
  nativeBuildInputs = [ copyDesktopItems ];
  desktopItems = [ "${src}/OwnCloud.desktop" ];
  postInstall = ''
    mkdir -p $out/etc/xdg/autostart
    substitute ${src}/OwnCloud.desktop $out/etc/xdg/autostart/OwnCloud.desktop --replace-fail " --showsettings" ""
  '';
}