{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.tealdeer.enable {
        programs.tealdeer = {
          enable = true;
          enableAutoUpdates = true;
          settings.updates.auto_update = true;
        };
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
        config = lib.mkIf config.features.tealdeer.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".cache/tealdeer"
            ];
          });
        };

        options.features.tealdeer.enable = lib.mkOption {
          default = false;
          description = "Enable tealdeer (fast tldr client written in Rust).";
          type = lib.types.bool;
        };
      };
  };
}
