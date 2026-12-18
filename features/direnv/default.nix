_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.direnv.enable {
        programs.direnv = {
          config.global.hide_env_diff = true;
          enable = true;
          enableBashIntegration = osConfig.features.bash.enable;
          enableFishIntegration = osConfig.features.fish.enable;
          enableNushellIntegration = osConfig.features.nushell.enable;
          nix-direnv.enable = true;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.direnv.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/direnv"
              ];
            }
          );
        };

        options.features.direnv.enable = lib.mkOption {
          default = false;
          description = "Enable direnv (an environment switcher for the shell).";
          type = lib.types.bool;
        };
      };
  };
}
