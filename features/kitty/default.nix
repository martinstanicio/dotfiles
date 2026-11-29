{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.kitty.enable {
    home-manager.sharedModules = [
      {
        programs = {
          kitty = {
            enable = true;
            shellIntegration = {
              enableBashIntegration = config.features.bash.enable;
              enableFishIntegration = config.features.fish.enable;
            };
          };
          noctalia.settings.theme.templates.builtin_ids = ["kitty"];
        };
      }
    ];
  };

  options.features.kitty.enable = lib.mkOption {
    default = false;
    description = "Enable Kitty (GPU-accelerated terminal emulator).";
    type = lib.types.bool;
  };
}
