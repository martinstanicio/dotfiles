_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.eza.enable {
        programs = {
          eza = {
            enable = true;
            enableBashIntegration = osConfig.features.bash.enable;
            enableFishIntegration = osConfig.features.fish.enable;
            enableNushellIntegration = osConfig.features.nushell.enable;
            extraOptions = [
              "--classify"
              "--group-directories-first"
              "--no-quotes"
            ];
            git = osConfig.features.git.enable;
          };
          noctalia.settings.theme.templates.community_ids = [ "eza" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.eza.enable = lib.mkOption {
        default = false;
        description = "Enable eza (a modern replacement for ls).";
        type = lib.types.bool;
      };
    };
  };
}
