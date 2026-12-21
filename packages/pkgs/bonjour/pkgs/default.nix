{ 
  buildEnv,
  system, work,
  remmina, firefox, bitwarden-desktop, vscode, flclash, qq, wechat
}: 
buildEnv {
  name = "bonjour-default";
  paths = [ 
    system
    remmina
    firefox
    bitwarden-desktop
    vscode
    flclash
    qq
    wechat
    work
  ];
}