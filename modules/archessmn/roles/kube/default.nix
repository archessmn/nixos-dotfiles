{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.archessmn.roles.kube;
in
{
  options.archessmn.roles.kube = {
    enable = mkOption {
      type = types.bool;
      default = false;
    };

    role = lib.mkOption {
      default = "agent";

      type = lib.types.enum [
        "server"
        "agent"
      ];
    };

    serverAddr = lib.mkOption {
      type = lib.types.str;
      default = "";
    };
  };

  config = mkIf cfg.enable {
    age.secrets.k3s-token.file = lib.mkIf (cfg.role == "server") ../../../../secrets/kube/token.age;

    environment.systemPackages = lib.mkMerge [
      (lib.mkIf (cfg.role == "server") [ pkgs.kubernetes-helm ])
    ];

    services.k3s = {
      enable = true;
      role = cfg.role;
      tokenFile = lib.mkIf (cfg.role == "server") config.age.secrets.k3s-token.path;
      clusterInit = lib.mkIf (cfg.role == "server") true;
      serverAddr = cfg.serverAddr;
      extraFlags = lib.mkIf (cfg.role == "server") [
        "--disable=traefik"
        "--cluster-cidr=10.42.0.0/16,fcfc:2110:6942::/56"
        "--service-cidr=10.43.0.0/16,fcfc:2110:6943::/112"
      ];
    };

    services.openiscsi = {
      enable = true;
      name = "${config.networking.hostName}-initiatorhost";
    };
  };
}
