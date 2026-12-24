_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      config = lib.mkIf config.features.waydroid.enable {
        preservation.preserveAt."/persist" = {
          directories = [
            "/var/lib/waydroid"
          ];

          users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/waydroid"
              ];
            }
          );
        };

        virtualisation.waydroid = {
          enable = true;
          package = pkgs.waydroid-nftables;
        };
      };

      options.features.waydroid.enable = lib.mkOption {
        default = false;
        description = "Enable Waydroid (container-based Android runtime).";
        type = lib.types.bool;
      };
    };
}
