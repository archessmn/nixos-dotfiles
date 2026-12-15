{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.archessmn.roles.frigate;
in
{
  options.archessmn.roles.frigate = {
    enable = mkOption {
      type = types.bool;
      default = false;
    };
  };

  config = mkIf cfg.enable {
    virtualisation.oci-containers.backend = "docker";

    virtualisation.oci-containers.containers.frigate = {
      autoStart = true;

      image = "ghcr.io/blakeblackshear/frigate:stable@sha256:a9e0ec7bddeef8ee1d1b4862104c2986156eece3dbf94727d86e0580c05e6358";

      # ports = [
      #   "5000:5000"
      # ];

      devices = [
        "/dev/apex_0:/dev/apex_0"
        "/dev/apex_1:/dev/apex_1"
      ];

      volumes = [
        "/etc/localtime:/etc/localtime:ro"
        "/deep-storage-pool/frigate/config:/config"
        "/deep-storage-pool/frigate/new-media:/media/frigate"
      ];

      extraOptions = [
        "--shm-size"
        "128mb"
        "--mount"
        "type=tmpfs,dst=/tmp/cache,tmpfs-size=1000000000"
        "--network=host"
      ];

      # labels = {
      #   "traefik.http.routers.kanidm.rule" = "Host(`idm.archess.mn`)";
      #   "traefik.http.services.kanidm.loadbalancer.server.port" = "8443";
      #   "traefik.http.services.kanidm.loadbalancer.server.scheme" = "https";
      # };
    };
  };
}
