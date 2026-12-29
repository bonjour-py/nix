{
  systemd.network.networks = {
    "10-eno1".address = [
      "192.168.110.95/24"
      "192.168.110.96/24"
      "192.168.110.97/24"
    ];
    "20-incusbr-work" = {
      name = "incusbr-work";
      address = ["192.168.59.46/28"];
      dns = ["192.168.59.46"];
      domains = ["~work.bonjour"];
    };
  };
  networking.firewall.trustedInterfaces = ["incusbr-work"];
  virtualisation.incus.preseed = {
    networks = [
      {
        project = "work";
        name = "incusbr-work";
        type = "bridge";
        config = {
          "dns.domain" = "work.bonjour";
          "dns.search" = "work.bonjour";
          "ipv4.address" = "192.168.59.46/28";
          "ipv4.dhcp" = "true";
          "ipv4.nat" = "true";
          "ipv4.nat.address" = "192.168.110.95";
          "ipv6.address" = "none";
        };
      }
    ];
    projects = [
      {
        name = "work";
        config = {
          "features.images" = "false";
          restricted = "true";
          "restricted.networks.access" = "incusbr-work";
          "restricted.containers.nesting" = "allow";
        };
      }
    ];
    profiles = [
      {
        project = "work";
        name = "default";
        devices = {
          eth0 = {
            network = "incusbr-work";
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
