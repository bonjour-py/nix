{pkgs, ...}:{
  imports = [
    ./bonjour.nix
    ./work.nix
  ];
  fileSystems."/var/lib/incus" = {
    device = "UUID=324394db-5218-4f0a-acfc-a6d54932aa5e";
    fsType = "btrfs";
    options = [ "subvol=@incus" "compress=zstd" ];
  };
  virtualisation.incus = {
    enable = true;
    package = pkgs.incus;
    ui.enable = true;
    preseed = {
      config = {
        "core.https_address" = "[::]:443";
        "user.ui.title" = "server.bonjour";
        # "user.ui.image_servers" = ''
        #   [
        #       {
        #           "name": "mirror-tsinghua",
        #           "url": "https://mirrors.tuna.tsinghua.edu.cn/lxc-images/",
        #           "protocol": "simplestreams"
        #       },
        #       {
        #           "name": "oci-github",
        #           "url": "https://ghcr.io",
        #           "protocol": "oci"
        #       },
        #       {
        #           "name": "oci-dockerhub",
        #           "url": "https://docker.io",
        #           "protocol": "oci"
        #       }
        #   ]
        # '';
        "core.https_trusted_proxy" = "192.168.59.255";
      };
      storage_pools = [
        {
          config = {
            source = "/var/lib/incus/storage-pools/default";
            "volatile.initial_source" = "/var/lib/incus/storage-pools/default";
          };
          description = "";
          name = "default";
          driver = "btrfs";
        }
      ];
      profiles = [
        {
          config = { };
          description = "Default Incus profile";
          devices = { };
          name = "default";
          project = "";
        }
      ];
      projects = [
        {
          config = {
            "features.images" = "true";
            "features.networks" = "true";
            "features.networks.zones" = "true";
            "features.profiles" = "true";
            "features.storage.buckets" = "true";
            "features.storage.volumes" = "true";
          };
          description = "Default Incus project";
          name = "default";
        }
      ];
      certificates = [
        {
          name = "bonjour";
          type = "client";
          restricted = false;
          projects = [ ];
          certificate = "MIICuzCCAkKgAwIBAgIUNkh+ap//1gQJCZmQGA4FeBg08acwCgYIKoZIzj0EAwMwgZMxCzAJBgNVBAYTAkNOMRAwDgYDVQQIDAdCZWlqaW5nMRAwDgYDVQQHDAdCZWlqaW5nMRMwEQYDVQQKDApCb25qb3VyIExJMRIwEAYDVQQLDAlCb25qb3VyTEkxEjAQBgNVBAMMCUJvbmpvdXJMSTEjMCEGCSqGSIb3DQEJARYUYm9uam91ckBib25qb3VyLnpvbmUwIBcNMjQxMTEzMDM1MzMwWhgPMjEyNDEwMjAwMzUzMzBaMIGTMQswCQYDVQQGEwJDTjEQMA4GA1UECAwHQmVpamluZzEQMA4GA1UEBwwHQmVpamluZzETMBEGA1UECgwKQm9uam91ciBMSTESMBAGA1UECwwJQm9uam91ckxJMRIwEAYDVQQDDAlCb25qb3VyTEkxIzAhBgkqhkiG9w0BCQEWFGJvbmpvdXJAYm9uam91ci56b25lMHYwEAYHKoZIzj0CAQYFK4EEACIDYgAE/q65C5nSYaiOm6095pQGnOEAk7P2mW0FkUyJzc5SWtvC+UOiqQiBTAcsiiVfcgYUCE2iYHrstn5srzHPfDQoLLrjpoklT6wWBIspEJhspMTqZXhaetfziVyp8XoyfIkCo1MwUTAdBgNVHQ4EFgQUri21cSjdebXomtH4/keddL5AvH4wHwYDVR0jBBgwFoAUri21cSjdebXomtH4/keddL5AvH4wDwYDVR0TAQH/BAUwAwEB/zAKBggqhkjOPQQDAwNnADBkAjBxDx4/PybKsUTBwp05R9x1fTGwzw13DlbWiPCJ8zVD36gg9bUw4NEXZahvnlyZ+WsCMGjwOUIauvigu9L4ratzY+ubteWflOpPwmTN82ioIqlakbrFCQy4GJYHGHGxYWO0XA==";
          description = "Bonjour LI";
        }
      ];
    };
  };
  security.apparmor.enable = true;
  systemd.network.networks."10-incusbr-bonjour" = {
    name = "incusbr-bonjour";
    address = ["192.168.59.30/28"];
    dns = ["192.168.59.30"];
    domains = ["~server.bonjour"];
  };
  networking.firewall = {
    allowedTCPPorts = [ 80 443 ];
    trustedInterfaces = ["incusbr-bonjour"];
  };
  users.users.bonjour.extraGroups = ["incus-admin"];
}