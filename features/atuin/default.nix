_: {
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
          enableNushellIntegration = osConfig.features.nushell.enable;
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
      {
        config = lib.mkIf config.features.atuin.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/atuin"
              ];
            }
          );
        };

        options.features.atuin.enable = lib.mkOption {
          default = false;
          description = "Enable Atuin (magical shell history).";
          type = lib.types.bool;
        };
      };
  };
}
