{
  system,
  hostname,
  config,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nixpkgs.hostPlatform = system;

  archessmn = {
    desktop = {
      enable = false;
    };

    system = {
      bootloader = "hardware-defined";
      docker = true;
      tailscale.advertiseExitNode = true;
    };

    roles = {
      traefik.enable = true;
      uptime-kuma.enable = true;
      vaultwarden.enable = true;
      consul = {
        client.enable = true;
        server.enable = true;
      };
      # nomad = {
      #   server.enable = true;
      # };

      patroni.enable = true;

      kanidm.server.enable = true;

      keycloak.enable = true;

      beszel = {
        agent = {
          enable = true;
          filesystem = "sda3";
        };
        hub.enable = true;
      };

      acme.enable = true;

      soju = {
        enable = true;
        openFirewall = true;
      };

      prometheus.enable = true;
    };
  };

  services.consul.extraConfig.recursors = [
    "161.97.189.51"
    "161.97.189.52"
    "2a02:c206:5028::1:53"
    "2a02:c206:5028::2:53"
  ];

  # Manually set IPv6 Address
  networking = {
    dhcpcd = {
      IPv6rs = true;
    };
    interfaces = {
      ens18.useDHCP = true;
      # ens18.ipv4.addresses = [{
      #   address = "185.213.25.136";
      #   prefixLength = 24;
      # }];
      ens18.ipv6.addresses = [
        {
          address = "2a02:c206:2228:4949:0000:0000:0000:0001";
          prefixLength = 64;
        }
      ];
    };

    # nameservers = [
    #   "161.97.189.51"
    #   "161.97.189.52"
    #   "2a02:c206:5028::1:53"
    #   "2a02:c206:5028::2:53"
    # ];

    # defaultGateway = {
    #   address = "185.213.25.1";
    #   interface = "ens18";
    # };
    defaultGateway6 = {
      address = "fe80::1";
      interface = "ens18";
    };
  };

  # Include Agenix Secrets
  age.secrets.cloudflare_dns_env.file = ../../secrets/${hostname}/cloudflare_dns.env.age;
  age.secrets.traefik_kanidm_env.file = ../../secrets/${hostname}/traefik_kanidm.env.age;
  age.secrets.vaultwarden_env.file = ../../secrets/${hostname}/vaultwarden.env.age;

  services.murmur = {
    enable = true;
    openFirewall = true;
    welcometext = "Roses Media Mumble Server";
    registerName = "rosesmedia";
    registerHostname = "mumble.roses.media";
  };

  age.secrets.matterbridge_toml.file = ../../secrets/${hostname}/matterbridge.toml.age;

  virtualisation.oci-containers.containers.matterbridge = {
    autoStart = true;

    image = "ghcr.io/matterbridge-org/matterbridge:latest@sha256:93a060b99954f4780aeb11bd2b5a95b698cab53ea04a153c4ece25ee214d1e0d";

    volumes = [
      "${config.age.secrets.matterbridge_toml.path}:/etc/matterbridge/matterbridge.toml"
    ];
  };

  networking.hostName = "tsuro";

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;
  # networking.domain = "";
  # services.openssh.enable = true;
  # users.users.root.openssh.authorizedKeys.keys = [ ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID7Oux90eiurP5T1vQ9PF6ibIxxzAQBrPB8ZWnuk0Vvb'' ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG0HpThCYE2gOZvrU8sRFqeOKS4llKMzALqx5+T+zxpV'' ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDcmDNjKEltZB9ZTijvfnka09iTJQ5Ro7QXBKhXpC4Ey'' ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMh2mUHL7drQsnB/3q4PDBD6XoQTB6OOr5bXXvqwlxYa'' ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICFI0pAOSkn/deHOz31uavaCWQ770w9Bxv3MVC9Jsts3'' ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICR2wCQqZvFKmKByOGBAAjv4EdsFXvxzbVx0a15EjBpz'' ''sk-ecdsa-sha2-nistp256@openssh.com AAAAInNrLWVjZHNhLXNoYTItbmlzdHAyNTZAb3BlbnNzaC5jb20AAAAIbmlzdHAyNTYAAABBBB252zkVQgeI4NPUSqt0UzIxicmUspZr2SzPeb18IktFzeqsL/X6+g8AF4lBymuuiJPpMVMmDR9ux10YgW41HFMAAAAEc3NoOg=='' ''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBjm5bvRdZcofeBZ/lhke5hIKRAyejACr3tw7LQJUfl7'' ];
  system.stateVersion = "23.11";
}
