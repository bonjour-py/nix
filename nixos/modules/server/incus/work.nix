{
  systemd.network = {
    netdevs."20-macvlan" = {
      netdevConfig = {
        Name = "macvlan";
        Kind = "macvlan";
      };
      macvlanConfig.Mode = "bridge";
    };
    networks = {
      "20-macvlan" = {
        name = "macvlan";
        address = ["192.168.110.95/24"];
        gateway = ["192.168.110.1"];
        dns = ["114.114.114.114" "223.5.5.5"];
      };
      "10-eno1".macvlan = ["macvlan"];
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
          "ipv4.dhcp" = "true";
          "ipv4.nat" = "true";
          "ipv4.nat.address" = "192.168.110.95";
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
