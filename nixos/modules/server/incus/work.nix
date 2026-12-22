{
  systemd.network.networks."10-eno1".address = ["192.168.110.95/24"];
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
        config."features.images" = "false";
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
        config."security.nesting" = "true";
      }
    ];
  };
}
