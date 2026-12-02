{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.atuin.enable {
        programs.atuin = {
          daemon.enable = true;
          enable = true;
          enableBashIntegration = osConfig.features.bash.enable;
          enableFishIntegration = osConfig.features.fish.enable;
          forceOverwriteSettings = true;
          settings.update_check = false;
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
        config = lib.mkIf config.features.atuin.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".local/share/atuin"
            ];
          });
        };

        options.features.atuin.enable = lib.mkOption {
          default = false;
          description = "Enable Atuin (magical shell history).";
          type = lib.types.bool;
        };
      };
  };
}
