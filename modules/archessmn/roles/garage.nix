{
  config,
  lib,
  pkgs,
  unstable-pkgs,
  hostname,
  ...
}:

let
  cfg = config.archessmn.roles.garage;
  garage-package = unstable-pkgs.garage_2;
in

{
  options.archessmn.roles.garage = {
    enable = lib.mkEnableOption "garage";
    domains = {
      s3 = lib.mkOption {
        description = "Domain name used by s3 clients";
        type = lib.types.str;
      };

      web = lib.mkOption {
        description = "Root domain name used to serve web-accessible buckets.";
        type = lib.types.str;
      };
    };
  };

  config = lib.mkIf cfg.enable {
    age.secrets."garage-rpc-secret".file = ../../../secrets/${hostname}/garage/rpc-secret.age;
    age.secrets."garage-admin-token".file = ../../../secrets/${hostname}/garage/admin-token.age;

    services.garage = {
      enable = true;
      package = garage-package;
      extraEnvironment = {
        GARAGE_ALLOW_WORLD_READABLE_SECRETS = "true";
      };
      settings = {
        replication_factor = 1;
        rpc_bind_addr = "[::]:3901";
        rpc_public_addr = "127.0.0.1:3901";
        rpc_secret_file = "/run/credentials/garage.service/rpc-secret";
        s3_api = {
          s3_region = "garage";
          api_bind_addr = "[::]:3900";
          root_domain = cfg.domains.s3;
        };
        s3_web = {
          bind_addr = "[::]:3902";
          root_domain = cfg.domains.web;
          index = "index.html";
        };
        admin = {
          api_bind_addr = "[::]:3903";
          admin_token_file = "/run/credentials/garage.service/admin-token";
        };
      };
    };

    systemd.services.garage.serviceConfig = {
      LoadCredential = [
        "rpc-secret:${config.age.secrets."garage-rpc-secret".path}"
        "admin-token:${config.age.secrets."garage-admin-token".path}"
      ];
    };

    services.prometheus.scrapeConfigs = [
      {
        job_name = "garage";
        static_configs = [
          { targets = [ "localhost:3903" ]; }
        ];
      }
    ];

    users.users.archessmn.extraGroups = [ "garage" ];

    home-manager.users.archessmn.home.packages = [ garage-package ];

    services.traefik = {
      dynamicConfigOptions = {
        http = {
          routers = {
            garage-s3 = {
              rule = "Host(`cdn.temjin.infra.archess.mn`)";
              service = "garage-s3";
            };
            garage-web = {
              rule = "Host(`static.temjin.infra.archess.mn`) || Host(`*.static.temjin.infra.archess.mn`)";
              service = "garage-web";
            };

            archess-mn = {
              rule = "Host(`archess.mn`) || Host(`www.archess.mn`)";
              service = "garage-web";
              middlewares = [ "iocaine@file" ];
            };

            crap = {
              rule = "Host(`crap.archess.mn`)";
              service = "garage-web";
            };

            tower-archess-mn = {
              rule = "Host(`tower.archess.mn`)";
              service = "garage-web";
              middlewares = [ "cross-origin-isolated@file" ];
            };
          };

          middlewares = {
            cross-origin-isolated = {
              headers = {
                customResponseHeaders = {
                  Cross-Origin-Opener-Policy = "same-origin";
                  Cross-Origin-Embedder-Policy = "require-corp";
                };
              };
            };
          };

          services = {
            garage-s3 = {
              loadBalancer = {
                servers = [
                  {
                    url = "http://localhost:3900";
                  }
                ];
              };
            };
            garage-web = {
              loadBalancer = {
                servers = [
                  {
                    url = "http://localhost:3902";
                  }
                ];
              };
            };
          };
        };
      };
    };
  };
}
