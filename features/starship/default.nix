{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.starship.enable {
    home-manager.sharedModules = [
      {
        programs = {
          noctalia.settings.theme.templates.community_ids = ["starship"];
          starship = {
            enable = true;
            enableBashIntegration = config.features.bash.enable;
            enableFishIntegration = config.features.fish.enable;
            presets = lib.mkIf (!config.features.fonts.enable) ["plain-text-symbols"];
          };
        };
      }
    ];
  };

  options.features.starship.enable = lib.mkOption {
    default = false;
    description = "Enable Starship (cross-shell prompt).";
    type = lib.types.bool;
  };
}
