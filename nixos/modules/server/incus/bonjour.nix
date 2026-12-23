{
  systemd.network.networks."20-incusbr-bonjour" = {
    name = "incusbr-bonjour";
    address = ["192.168.59.30/28"];
    dns = ["192.168.59.30"];
    domains = ["~server.bonjour"];
  };
  networking.firewall.trustedInterfaces = ["incusbr-bonjour"];
  virtualisation.incus.preseed = {
    config."core.https_trusted_proxy" = "192.168.59.255";
    projects = [
      {
        name = "bonjour";
        config = {
          "features.images" = "false";
          restricted = "true";
          "restricted.networks.access" = "incusbr-bonjour";
        };
      }
    ];
    networks = [
      {
        project = "bonjour";
        name = "incusbr-bonjour";
        type = "bridge";
        config = {
          "dns.domain" = "server.bonjour";
          "dns.search" = "server.bonjour";
          "ipv4.address" = "192.168.59.30/28";
          "ipv4.dhcp" = "true";
          "ipv4.nat" = "true";
          "ipv6.address" = "none";
        };
      }
    ];
    profiles = [
      {
        project = "bonjour";
        name = "default";
        devices = {
          eth0 = {
            network = "incusbr-bonjour";
            type = "nic";
          };
          root = {
            path = "/";
            pool = "default";
            type = "disk";
          };
        };
      }
    ];
  };
}