_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.pgadmin.enable {
        home.packages = with pkgs; [
          pgadmin4-desktopmode
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.pgadmin.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (_: {
            directories = [
              ".pgadmin"
            ];
          });
        };

        options.features.pgadmin.enable = lib.mkOption {
          default = false;
          description = "Enable pgAdmin 4 (PostgreSQL administration and development platform).";
          type = lib.types.bool;
        };
      };
  };
}
