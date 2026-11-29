{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.starship.enable {
    home-manager.sharedModules = [
      {
        programs.starship = {
          enable = true;
          enableBashIntegration = config.features.bash.enable;
          enableFishIntegration = config.features.fish.enable;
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
