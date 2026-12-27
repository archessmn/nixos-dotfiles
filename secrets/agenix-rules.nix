let
  archessmn-adrasteia = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDcmDNjKEltZB9ZTijvfnka09iTJQ5Ro7QXBKhXpC4Ey archessmn@adrasteia";
  archessmn-helios = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAKbv0CfhD/1mE+OORtFtHcj9PA3Gal6S/+czXp82B0t archessmn@helios";
  archessmn-temjin = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMh2mUHL7drQsnB/3q4PDBD6XoQTB6OOr5bXXvqwlxYa archessmn@temjin";
  archessmn-zenith = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICFI0pAOSkn/deHOz31uavaCWQ770w9Bxv3MVC9Jsts3 archessmn@zenith";
  users = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
    archessmn-zenith
  ];

  adrasteia = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIABB/PMoz+XA2awYlfPEeFSeP/jM5aCZnsNKfBtsqm/x";
  helios = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH3+p1UoT9vEJh1ostrJX0r6tFZ+JiwZQM0Uoh8ZqklM";
  temjin = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA3TSB/Hx9BYN+UeGpVXQFtetVyuZ72MNcg0ADHGrxNP";
  tsuro = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFJW1+M6OciB/nTfRTuTUUECmRqZ+J0deoMfNCfv0pRI";
  rialto = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHmy1iZRvhJCQjWn2J3Nqi4NMtztvwLb3mCAe5Cs1ZkM";
  systems = [
    helios
    temjin
    tsuro
    rialto
  ];
in
{
  # Shared
  "beszel_key.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
  ]
  ++ systems;
  "senpai_password.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    adrasteia
    helios
  ];
  "maxmind_credentials.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
  ]
  ++ systems;

  "kube/token.age".publicKeys = [
    archessmn-helios
    rialto
  ];

  # Tsuro
  "tsuro/cloudflare_dns.env.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
    tsuro
  ];
  "tsuro/traefik_kanidm.env.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
    tsuro
  ];
  "tsuro/vaultwarden.env.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
    tsuro
  ];
  "tsuro/keycloak_postgres_password.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
    tsuro
  ];
  "tsuro/matterbridge.toml.age".publicKeys = [
    archessmn-adrasteia
    archessmn-helios
    archessmn-temjin
    tsuro
  ];

  # Temjin
  "temjin/gluetun.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/gluetun-protonvpn.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/immich.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/qbittorrent.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/qbittorrent-exporter.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/cloudflare_dns.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/booklore.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/arr/prowlarr_api_key.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/arr/radarr_api_key.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/arr/swur.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/arr/qbittorrent-labels.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/assets.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/chdrms/env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/chdrms/config.toml.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/firefly_db_password.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/firefly_app_key.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/firefly_cron_token.env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/grafana_secret_key.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/asterisk/extensions_sipcord.conf.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/asterisk/pjsip_sipcord.conf.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/garage/rpc-secret.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/garage/admin-token.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];
  "temjin/monster-tracker/env.age".publicKeys = [
    archessmn-helios
    archessmn-temjin
    temjin
  ];

  # Rialto
}
