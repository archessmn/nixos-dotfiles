{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.archessmn.roles.beszel.hub;
in
{
  options.archessmn.roles.beszel.hub = {
    enable = mkOption {
      type = types.bool;
      default = false;
    };
  };

  config = mkIf cfg.enable {
    systemd.tmpfiles.rules = [
      "d /opt/beszel-hub 1766 root root"
    ];

    virtualisation.oci-containers.backend = "docker";

    virtualisation.oci-containers.containers.beszel-hub = {
      autoStart = true;

      image = "docker.io/henrygd/beszel:latest@sha256:404d0eacf28fed29a756c5a6d96b5491204c878c3616b32be3cb6e1e1188220e";

      ports = [
        "8090:8090"
      ];

      environment = {
        APP_URL = "https://beszel.archess.mn";
      };

      volumes = [
        "/opt/beszel-hub:/beszel_data"
      ];

      labels = {
        "traefik.enable" = "true";
        "traefik.http.routers.beszel-hub.rule" = "Host(`beszel.archess.mn`)";
      };
    };
  };
}
