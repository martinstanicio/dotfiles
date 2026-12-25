_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.tailscale.enable (
        lib.mkMerge [
          {
            networking.firewall.trustedInterfaces = [ "tailscale0" ];

            preservation.preserveAt."/persist".directories = lib.mkIf config.features.preservation.enable [
              {
                directory = "/var/lib/tailscale";
                mode = "0700";
              }
            ];

            services.tailscale.enable = true;
          }

          (lib.mkIf config.features.sops.enable {
            services.tailscale = {
              authKeyFile = config.sops.secrets.tailscale-oauth-secret.path;
              authKeyParameters = {
                ephemeral = false;
                preauthorized = true;
              };
              extraUpFlags = lib.optionals (config.features.tailscale.tags != [ ]) [
                "--advertise-tags=${lib.concatStringsSep "," config.features.tailscale.tags}"
              ];
            };

            sops.secrets.tailscale-oauth-secret = { };
          })
        ]
      );

      options.features.tailscale = {
        enable = lib.mkOption {
          default = false;
          description = "Enable Tailscale mesh VPN.";
          type = lib.types.bool;
        };

        tags = lib.mkOption {
          default = [ "tag:nixos" ];
          description = "Tags to advertise when authenticating Tailscale via OAuth.";
          type = lib.types.listOf lib.types.str;
        };
      };
    };
}
