{
  systemd.network.networks."10-eno1".address = ["192.168.110.90/24"];
  networking.firewall.trustedInterfaces = ["incusbr-work"];
  virtualisation.incus.preseed = {
    networks = [
      {
        project = "work";
        name = "incusbr-work";
        type = "bridge";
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
