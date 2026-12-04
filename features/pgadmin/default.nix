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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.pgadmin.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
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
