/**
  # Traefik

  ## 🛠️ Tech Stack

  - [Traefik homepage](https://doc.traefik.io/traefik/)
    ([Traefik @ GitHub](https://github.com/traefik/traefik)).

  ## 📝 Documentation

  ### ❄️ NixOS

  - [services.traefik @ NixOS reference](https://search.nixos.org/options?query=services.traefik.).

  ## 🙇 Acknowledgements

  - [Traefik @ Official NixOS Wiki](https://wiki.nixos.org/wiki/Traefik).
  - [Traefik v2, un vrai reverse proxy @ Mondedie :fr:](https://mondedie.fr/d/11234-traefik-v2-un-vrai-reverse-proxy).
  - [Traefik avec A+ sur SSL Labs et les headers @ Docs Khroners :fr:](https://docs.khroners.fr/books/traefik-reverse-proxy-et-portainer/page/traefik-avec-a-sur-ssl-labs-et-les-headers).
*/
{ config, lib, ... }:
let
  inherit (lib.lists) last;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.strings) splitString;
  inherit (lib.types) str;

  cfg = config.biapy.services.traefik;
  administrationPort = last (splitString ":" cfg.administrationAddress);
in
{
  options.biapy.services.traefik = {
    enable = mkEnableOption "Traefik";

    administrationAddress = mkOption {
      type = str;
      description = "Listening address for administration Web UIs";
      default = "127.0.0.1:4443";
    };

    apiHost = mkOption {
      type = str;
      description = "Host name for the Traefik dashboard";
      default = "traefik.localhost";
    };
  };

  config = mkIf cfg.enable {
    services.traefik = {
      enable = mkDefault true;

      staticConfigOptions = {
        entryPoints = {
          web = {
            address = mkDefault ":80";
            asDefault = mkDefault true;
            http.redirections.entrypoint = {
              to = mkDefault "websecure";
              scheme = mkDefault "https";
            };
          };

          websecure = {
            address = mkDefault ":443";
            asDefault = mkDefault true;
            http.tls.certResolver = mkDefault "letsencrypt";
          };

          administration = {
            address = mkDefault cfg.administrationAddress;
            http.tls.certResolver = mkDefault "letsencrypt";
          };

          metrics = {
            address = mkDefault ":9100";
          };
        };

        # Listen for Prometheus queries on the "metrics" entry point.
        metrics.prometheus = mkDefault {
          entryPoint = "metrics";
          buckets = [
            0.1
            0.3
            1.2
            5.0
          ];
          addEntryPointsLabels = true;
          addRoutersLabels = true;
          addServicesLabels = true;
        };

        log = {
          level = mkDefault "INFO";
          filePath = mkDefault "${config.services.traefik.dataDir}/traefik.log";
          format = mkDefault "json";
        };

        certificatesResolvers.letsencrypt.acme = {
          email = mkDefault "pierre-yves@landure.fr";
          storage = "${config.services.traefik.dataDir}/acme.json";
          httpChallenge.entryPoint = mkDefault "web";
        };

        api.dashboard = mkDefault true;
        # Access the Traefik dashboard on <Traefik IP>:8080 of your server.
        # api.insecure = true;
      };

      dynamicConfigOptions = {
        http = {
          middlewares = {
            # Redirect to the canonical "www." host.
            add-www.redirectRegex = mkDefault {
              regex = "^https?://(www\\.)?([^/]+)(/(.+))?$";
              replacement = "https://www.\${2}/\${4}";
              permanent = true;
            };

            # Redirect to the canonical host without "www.".
            remove-www.redirectRegex = mkDefault {
              regex = "^https?://(www\\.)?([^/]+)(/(.+))?$";
              replacement = "https://\${2}/\${4}";
              permanent = true;
            };

            # Enable gzip compression. Settings from mondedie.fr.
            # https://mondedie.fr/d/11234-traefik-v2-un-vrai-reverse-proxy
            compress.compress = mkDefault {
              excludedContentTypes = [ "text/event-stream" ];
            };

            # HTTP Strict-Transport-Security. Settings from mondedie.fr.
            hsts.headers = mkDefault {
              forceSTSHeader = true;
              stsSeconds = 315360000;
              stsIncludeSubdomains = true;
              stsPreload = true;
            };

            # Security-related response headers. Settings from mondedie.fr.
            security.headers = mkDefault {
              accessControlMaxAge = 100;
              addVaryHeader = true;
              browserXssFilter = true;
              contentTypeNosniff = true;
              customFrameOptionsValue = "SAMEORIGIN";
              referrerPolicy = "same-origin";
              permissionsPolicy = "geolocation=(self), vibrate=(self), microphone=(), camera=(), fullscreen=*";
            };

            https-redirect.redirectScheme = mkDefault {
              scheme = "https";
              permanent = true;
            };

            traefik-dashboard-redirect.redirectRegex = mkDefault {
              regex = "^/.*";
              replacement = "https://${cfg.apiHost}:${administrationPort}/dashboard/";
            };
          };

          routers = {
            traefik-https = {
              entryPoints = [ "administration" ];
              service = "api@internal";
              rule = "Host(`${cfg.apiHost}`) && (PathPrefix(`/api`) || PathPrefix(`/dashboard`))";
              middlewares = [
                "hsts@file"
                "security@file"
              ];
              tls = { };
            };

            traefik-root-https = {
              entryPoints = [ "administration" ];
              service = "api@internal";
              rule = "Host(`${cfg.apiHost}`)";
              middlewares = [
                "hsts@file"
                "security@file"
                "traefik-dashboard-redirect"
              ];
              tls = { };
            };
          };
          services = { };

          # Allow backends with self-signed certificates.
          # Use with: traefik.http.services.<name>.loadbalancer.serverstransport = "tls-skip-verify@file"
          serversTransports.tls-skip-verify.insecureSkipVerify = mkDefault true;
        };

        # TLS options from Khroners:
        # https://docs.khroners.fr/books/traefik-reverse-proxy-et-portainer/page/traefik-avec-a-sur-ssl-labs-et-les-headers
        tls.options = {
          default = mkDefault {
            minVersion = "VersionTLS13";
            sniStrict = true;
            cipherSuites = [
              "TLS_AES_256_GCM_SHA384" # TLS 1.3
              "TLS_CHACHA20_POLY1305_SHA256" # TLS 1.3
            ];
            curvePreferences = [
              "secp521r1"
              "secp384r1"
            ];
          };
        };
      };
    };
  };
}
