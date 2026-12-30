{ makeDesktopItem, remmina }: makeDesktopItem {
  name = "work.wxwork";
  desktopName = "企业微信";
  icon = ./icons/windows.svg;
  exec = ''${remmina}/bin/remmina -c "rdp://bonjour:zdU76+p0wBg=@192.168.110.95" --set-option "sound=local" --set-option "scale=2" --set-option "microphone=sys:pulse" --set-option "multitransport=1" --enable-fullscreen'';
}