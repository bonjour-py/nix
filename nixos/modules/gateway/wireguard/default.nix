{config, ...}:{
  age.secrets = {
    "wireguard/gateway.private" = {
      file = ./gateway.private.age;
      group = "systemd-network";
      mode = "640";
    };
    "wireguard/gateway-server.preshared" = {
      file = ./gateway-server.preshared.age;
      group = "systemd-network";
      mode = "640";
    };
    "wireguard/gateway-desktop.preshared" = {
      file = ./gateway-desktop.preshared.age;
      group = "systemd-network";
      mode = "640";
    };
    "wireguard/gateway-laptop.preshared" = {
      file = ./gateway-laptop.preshared.age;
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
        ListenPort = 51820;
        RouteTable = "main";
        PrivateKeyFile = config.age.secrets."wireguard/gateway.private".path;
      };
      wireguardPeers = [
        {
          PublicKey = "pqRDNzPfs9jEzN5I2xmLLpzcJQXgviELcVXuSF1KP1c=";
          PresharedKeyFile = config.age.secrets."wireguard/gateway-server.preshared".path;
          AllowedIPs = ["192.168.59.254/32" "192.168.59.30/28"];
        }
        {
          PublicKey = "ExalSxnw/1BD/4+C/WGx7sr2j+20ZP0GaCdOREonLmY=";
          PresharedKeyFile = config.age.secrets."wireguard/gateway-laptop.preshared".path;
          AllowedIPs = ["192.168.59.251/32"];
        }
        {
          PublicKey = "IMg+/XWKx2VVGzzoVN0Chtka5ZD6USwk6UnPL5I5SQM=";
          PresharedKeyFile = config.age.secrets."wireguard/gateway-desktop.preshared".path;
          AllowedIPs = ["192.168.59.252/32"];
        }
      ];
    };
    networks."40-wireguard" = {
      name= "wireguard";
      address = ["192.168.59.255/32"];
      dns = ["192.168.59.254"];
      domains = ["bonjour" "~server.bonjour"];
      networkConfig.IPv4Forwarding = true;
    };
  };
  networking.firewall.allowedUDPPorts = [51820];
  services.resolved.settings.Resolve.DNSStubListenerExtra = "192.168.59.255";
}
