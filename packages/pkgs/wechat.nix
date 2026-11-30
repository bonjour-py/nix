{pkgs}: (
  import pkgs.path {
    system = "x86_64-linux";
    config.allowUnfree = true;
  }
).wechat.overrideAttrs (
  _: {
    version = "4.1.13";
    src = pkgs.fetchurl {
      url = "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb";
      hash = "sha256-1bIcbiEYaliywv1BcSpO+Q+UUnNZMaa4UA6FxbCROws=";
    };
  }
)