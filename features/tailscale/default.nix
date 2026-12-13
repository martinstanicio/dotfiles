_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.tailscale.enable {
        networking.firewall.trustedInterfaces = [ "tailscale0" ];

        preservation.preserveAt."/persist".directories = lib.mkIf config.features.preservation.enable [
          {
            directory = "/var/lib/tailscale";
            mode = "0700";
          }
        ];

        services.tailscale.enable = true;
      };

      options.features.tailscale.enable = lib.mkOption {
        default = false;
        description = "Enable Tailscale mesh VPN.";
        type = lib.types.bool;
      };
    };
}
