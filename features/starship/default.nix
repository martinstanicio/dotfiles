{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.starship.enable {
        programs = {
          noctalia.settings.theme.templates.community_ids = [ "starship" ];
          starship = {
            enable = true;
            enableBashIntegration = osConfig.features.bash.enable;
            enableFishIntegration = osConfig.features.fish.enable;
            presets = lib.mkIf (!osConfig.features.fonts.enable) [ "plain-text-symbols" ];
          };
        };
      };

    nixos.default = { lib, ... }: {
      options.features.starship.enable = lib.mkOption {
        default = false;
        description = "Enable Starship (cross-shell prompt).";
        type = lib.types.bool;
      };
    };
  };
}
