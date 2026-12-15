_: {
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
            enableNushellIntegration = osConfig.features.nushell.enable;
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
