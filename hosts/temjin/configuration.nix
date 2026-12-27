{
  hostname,
  pkgs,
  system,
  config,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  boot.kernelModules = [ "zfs" ];

  boot.zfs.forceImportRoot = false;

  # boot.zfs.extraPools = [ "deep-storage-pool" ];

  nixpkgs.hostPlatform = system;

  networking.hostName = "temjin";
  networking.hostId = "12854296";

  archessmn = {
    desktop = {
      enable = false;
    };

    system = {
      bootloader = "systemd";
      docker = true;

      security.agenix.enable = true;
      tailscale = {
        advertiseExitNode = true;
        advertiseRoutes = "10.0.0.0/15";
      };
    };

    home.home-manager.desktop.git.enable = true;

    roles = {
      traefik.enable = true;

      frigate.enable = true;

      gluetun.enable = true;
      qbittorrent.enable = true;

      consul = {
        client.enable = true;
      };

      immich = {
        enable = true;
        uploadLocation = "/deep-storage-pool/immich";
      };

      jellyfin.enable = true;
      seerr.enable = true;

      patroni.enable = true;

      book-downloader.enable = true;
      booklore.enable = true;

      beszel.agent = {
        enable = true;
        extraFileSystems = [
          "/deep-storage-pool"
        ];
        nics = [
          "-enp0s31f6"
        ];
      };

      arr = {
        prowlarr.enable = true;
        radarr.enable = true;
        sonarr.enable = true;
      };

      grafana.enable = true;
      prometheus.enable = true;

      jenkins.enable = true;

      acme.enable = true;

      chdrms.enable = true;

      asterisk.enable = true;

      snowflake-proxy.enable = true;
      gluetun-protonvpn.enable = true;

      hummer.enable = true;

      minecraft.enable = true;

      # firefly-iii.enable = true;

      garage = {
        enable = true;
        domains = {
          s3 = "cdn.temjin.infra.archess.mn";
          web = "static.temjin.infra.archess.mn";
        };
      };

      monster-tracker.enable = true;
    };
  };

  networking.firewall.interfaces.br0.allowedTCPPorts = [
    5060 # SIP
    5061 # SIP
    5000 # frigate
  ];
  networking.firewall.interfaces.br0.allowedUDPPorts = [
    5060
    5061
  ];

  age.secrets.gluetun_env.file = ../../secrets/${hostname}/gluetun.env.age;
  age.secrets.gluetun-protonvpn_env.file = ../../secrets/${hostname}/gluetun-protonvpn.env.age;
  age.secrets.qbittorrent_env.file = ../../secrets/${hostname}/qbittorrent.env.age;
  age.secrets.cloudflare_dns_env.file = ../../secrets/${hostname}/cloudflare_dns.env.age;

  networking = {
    useDHCP = false;

    interfaces.enp0s31f6.useDHCP = false;

    bridges = {
      br0 = {
        interfaces = [
          "enp0s31f6"
        ];
      };
    };

    interfaces.br0 = {
      ipv4.addresses = [
        {
          address = "10.0.0.10";
          prefixLength = 15;
        }
      ];
      ipv6.addresses = [
        {
          address = "2a02:6b67:e845:700::10";
          prefixLength = 64;
        }
      ];
    };

    # "2a02:6b67:e841:4900::10/64"

    defaultGateway = "10.0.0.1";
    defaultGateway6 = {
      address = "2a02:6b67:e845:700::1";
      interface = "br0";
    };
  };

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu;
      runAsRoot = true;
    };
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  programs.virt-manager.enable = true;

  users.users.archessmn.extraGroups = [
    "libvirtd"
    "kvm"
  ];

  hardware.coral.pcie.enable = true;

  services.vscode-server.enable = true;

  environment.systemPackages = with pkgs; [
    zfs
  ];

  system.stateVersion = "25.11";
}
