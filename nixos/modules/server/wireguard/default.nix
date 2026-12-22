{config, ...}:{
  age.secrets = {
    "wireguard/server.private" = {
      file = ./server.private.age;
      group = "systemd-network";
      mode = "640";
    };
    "wireguard/gateway-server.preshared" = {
      file = ./gateway-server.preshared.age;
      group = "systemd-network";
      mode = "640";
    };
  };
  systemd.network = {
    netdevs."40-wireguard" = {
      netdevConfig = {
        Name = "wireguard";
        Kind = "wireguard";
      };
      wireguardConfig = {
        RouteTable = "main";
        PrivateKeyFile = config.age.secrets."wireguard/server.private".path;
      };
      wireguardPeers = [
        {
          PublicKey = "IVgZMl95LtD/UzhGWZZDV6gGdBnnFFvhJafXGkCXuk0=";
          PresharedKeyFile = config.age.secrets."wireguard/gateway-server.preshared".path;
          Endpoint = "gateway.bonjour.zone:51820";
          PersistentKeepalive = 25;
          AllowedIPs = [
            "192.168.59.255/32"
            "192.168.59.251/32"
            "192.168.59.252/32"
            "192.168.59.14/28"
          ];
        }
      ];
    };
    networks."40-wireguard" = {
      name = "wireguard";
      address = ["192.168.59.254/32"];
      dns = ["192.168.59.255"];
      domains = ["bonjour" "~gateway.bonjour" "~oss-cn-beijing-internal.aliyuncs.com"];
    };
  };
  services.resolved.settings.Resolve.DNSStubListenerExtra = "192.168.59.254";
}